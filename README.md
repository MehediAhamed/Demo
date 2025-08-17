# Ultramega Shopping Page AI Suggestions API

This service provides AI-generated related product suggestions for shopping pages using association rules mined from transaction history.

## Features

- FastAPI endpoint for AI-generated related product suggestions
- Uses PySpark to analyze product catalog and transaction history from the `ultramega` MySQL database
- Train an FP-Growth model on transaction data to discover product associations
- Recommend related products based on items in a user's cart

## Requirements
- Python 3.8+
- FastAPI
- PySpark
- MySQL database with `ultramega` schema
- MySQL JDBC driver
- Uvicorn
- Transaction and item masterlist CSVs

## Setup

1. Install dependencies:
   ```
   pip install -r requirements.txt
   ```

2. Download MySQL JDBC driver and place it in your Spark/jars directory.

3. Update database credentials in `api.py`:
   ```python
   user="youruser",
   password="yourpassword"
   ```

4. Install FastAPI and PySpark with Uvicorn:
   ```
   pip install fastapi[all] pyspark uvicorn
   ```

## Running the API

1. Start the FastAPI server:
   ```
   uvicorn api:app --reload
   ```

2. The API will be available at `http://localhost:8000`.

## Usage

### 1. Train the Model

Send a POST request to `/train` with paths to your CSV files:

```json
POST /train
Content-Type: application/json

{
  "transactions_path": "path/to/transactions.csv",
  "items_path": "path/to/items.csv",
  "min_support": 0.01,
  "min_confidence": 0.01,
  "output_path": "/temp/association_rules.json"
}
```

Example using `curl`:
```bash
curl -X POST "http://localhost:8000/train" \
     -H "Content-Type: application/json" \
     -d '{"transactions_path":"transactions.csv","items_path":"items.csv"}'
```

### 2. Get Product Recommendations

Send a POST request to `/product_recommend_on_itemcode` with a list of item codes in the cart:

```json
POST /product_recommend_on_itemcode
Content-Type: application/json

{
  "items": ["ITEM123", "ITEM456"],
  "top_n": 5
}
```

Example using `curl`:
```bash
curl -X POST "http://localhost:8000/product_recommend_on_itemcode" \
     -H "Content-Type: application/json" \
     -d '{"items":["ITEM123","ITEM456"],"top_n":5}'
```

### Response

You will receive a list of recommended product names:
```json
{
  "recommendations": ["Recommended Product 1", "Recommended Product 2", ...]
}
```

## Notes

- You must train the model before requesting recommendations.
- The service uses PySpark's FP-Growth algorithm for mining association rules.
- For best results, use real transaction and item masterlist data.
- Ensure your MySQL server is running and accessible.
- PySpark must be able to connect to the database.
- For production, optimize Spark session management.

# License
MIT
