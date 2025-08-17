from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
from pyspark.sql import SparkSession
from pyspark.sql import functions as F
from pyspark.ml.fpm import FPGrowth
import threading
import os

app = FastAPI(title="Product Recommendation Service")

spark = SparkSession.builder.appName("FP_Growth_Service").getOrCreate()

rules_df = None
rules_lock = threading.Lock()  


class TrainParams(BaseModel):
    transactions_path: Optional[str] = None
    items_path: Optional[str] = None
    min_support: Optional[float] = 0.01
    min_confidence: Optional[float] = 0.01
    output_path: Optional[str] = "/temp/association_rules.json"

class CartItems(BaseModel):
    items: list[str]
    top_n: int = 5


@app.post("/train")
def train_fp_growth(params: TrainParams):
    global rules_df

    # Load CSVs
    transactions_df = spark.read.csv(params.transactions_path, header=True, inferSchema=True)
    items_df = spark.read.csv(params.items_path, header=True, inferSchema=True)

    # Group transactions
    basket_df = transactions_df.groupBy("TxnID").agg(F.collect_set("ItemCode").alias("items"))
    total_transactions = basket_df.count()

    # Train FP-Growth
    fpGrowth = FPGrowth(itemsCol="items", minSupport=params.min_support, minConfidence=params.min_confidence)
    model = fpGrowth.fit(basket_df)

    # Build association rules with names
    rules_temp = model.associationRules
    ante_names_df = rules_temp.withColumn("ItemCode", F.explode("antecedent")) \
        .join(items_df.select("ItemCode", "ItemDescription"), on="ItemCode", how="left") \
        .groupBy("antecedent", "consequent", "confidence", "lift", "support") \
        .agg(F.collect_list("ItemDescription").alias("AntecedentNames"))

    full_rules_temp = ante_names_df.withColumn("ItemCode", F.explode("consequent")) \
        .join(items_df.select("ItemCode", "ItemDescription"), on="ItemCode", how="left") \
        .groupBy("antecedent", "AntecedentNames", "consequent", "confidence", "lift", "support") \
        .agg(F.collect_list("ItemDescription").alias("ConsequentNames")) \
        .orderBy(F.desc("confidence"))

    # Save rules to JSON
    if not os.path.exists(os.path.dirname(params.output_path)):
        os.makedirs(os.path.dirname(params.output_path))
    full_rules_temp.coalesce(1).write.mode("overwrite").json(params.output_path)

    # Update global rules safely
    with rules_lock:
        rules_df = full_rules_temp.cache()

    return {"status": "success", "message": f"Association rules saved to {params.output_path}"}


@app.post("/product_recommend_on_itemcode")
def recommend(cart: CartItems):
    if not cart.items:
        return {"recommendations": []}

    with rules_lock:
        if rules_df is None:
            return {"error": "No association rules loaded. Train the model first."}
        filtered = rules_df.filter(F.expr(f"array_contains(antecedent, '{cart.items[0]}')"))
        for item in cart.items[1:]:
            filtered = filtered.union(rules_df.filter(F.expr(f"array_contains(antecedent, '{item}')")))

        exploded = filtered.withColumn("cons_name", F.explode("ConsequentNames")) \
                           .groupBy("cons_name") \
                           .agg(F.max("confidence").alias("confidence"), F.max("lift").alias("lift")) \
                           .orderBy(F.desc("confidence"), F.desc("lift"))

        recommendations = [row['cons_name'] for row in exploded.limit(cart.top_n).collect()]

    return {"recommendations": recommendations}


if __name__ == "__main__":
    import uvicorn
    uvicorn.run("product_recommendation_service:app", host="0.0.0.0", port=8000, reload=True)

