import mysql.connector
import csv
import os

HOST = "ultramega-db.chwwjhlyppxt.ap-southeast-1.rds.amazonaws.com"
USER = "admin"
PASSWORD = "kzYsKfNVI93lUuYb7umF"
OUTPUT_DIR = "rds_dump"

os.makedirs(OUTPUT_DIR, exist_ok=True)

try:
    # Connect without specifying a DB to list all
    conn = mysql.connector.connect(
        host=HOST,
        user=USER,
        password=PASSWORD
    )
    cursor = conn.cursor()

    cursor.execute("SHOW DATABASES")
    databases = [db[0] for db in cursor.fetchall() if db[0] not in ("information_schema", "performance_schema", "mysql", "sys")]

    for db in databases:
        print(f"\nDumping database: {db}")
        conn_db = mysql.connector.connect(
            host=HOST,
            user=USER,
            password=PASSWORD,
            database=db
        )
        cur_db = conn_db.cursor()

        cur_db.execute("SHOW TABLES")
        tables = [t[0] for t in cur_db.fetchall()]

        db_dir = os.path.join(OUTPUT_DIR, db)
        os.makedirs(db_dir, exist_ok=True)

        for table in tables:
            print(f"  Exporting table: {table}")
            cur_db.execute(f"SELECT * FROM {table}")
            rows = cur_db.fetchall()
            cols = [col[0] for col in cur_db.description]

            with open(os.path.join(db_dir, f"{table}.csv"), "w", newline="", encoding="utf-8") as f:
                writer = csv.writer(f)
                writer.writerow(cols)
                writer.writerows(rows)

        cur_db.close()
        conn_db.close()

except mysql.connector.Error as err:
    print(f"Error: {err}")

finally:
    if 'cursor' in locals():
        cursor.close()
    if 'conn' in locals():
        conn.close()

print("\n✅ Dump complete. All data saved in", OUTPUT_DIR)
