import mysql.connector
import os

HOST = "ultramega-db.chwwjhlyppxt.ap-southeast-1.rds.amazonaws.com"
USER = "admin"
PASSWORD = "kzYsKfNVI93lUuYb7umF"
OUTPUT_FILE = "schema_dump.sql"

try:
    conn = mysql.connector.connect(
        host=HOST,
        user=USER,
        password=PASSWORD
    )
    cursor = conn.cursor()

    cursor.execute("SHOW DATABASES")
    databases = [db[0] for db in cursor.fetchall() if db[0] not in ("information_schema", "performance_schema", "mysql", "sys")]

    with open(OUTPUT_FILE, "w", encoding="utf-8") as f:
        for db in databases:
            f.write(f"-- Database: {db}\n")
            cursor.execute(f"USE {db}")
            cursor.execute("SHOW TABLES")
            tables = [t[0] for t in cursor.fetchall()]

            for table in tables:
                cursor.execute(f"SHOW CREATE TABLE `{table}`")
                create_stmt = cursor.fetchone()[1]
                f.write(f"{create_stmt};\n\n")

    print(f"✅ Schema exported to {OUTPUT_FILE}")

except mysql.connector.Error as err:
    print(f"Error: {err}")

finally:
    if 'cursor' in locals():
        cursor.close()
    if 'conn' in locals():
        conn.close()
