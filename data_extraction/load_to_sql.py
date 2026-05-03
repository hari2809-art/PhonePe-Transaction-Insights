import pandas as pd
import pymysql

print("Starting script...")

# Load CSV
try:
    df = pd.read_csv("data/processed/aggregated_transaction.csv")
    print("CSV loaded. Rows:", len(df))
except Exception as e:
    print("❌ CSV Error:", e)
    exit()

# Connect to MySQL
try:
    print("Connecting to MySQL...")

    conn = pymysql.connect(
        host="localhost",
        user="root",
        password="@hari1423",
        database="phonepe",
        port=3306
    )

    print("✅ Connected to MySQL")

    cursor = conn.cursor()

except Exception as e:
    print("❌ Connection Error:", e)
    exit()

try:
    # Clear table
    cursor.execute("TRUNCATE TABLE aggregated_transaction")
    print("Table cleared")

    insert_query = """
    INSERT INTO aggregated_transaction
    (state, year, type, count, amount)
    VALUES (%s, %s, %s, %s, %s)
    """

    batch_size = 500
    batch = []

    for i, row in df.iterrows():
        batch.append((
            row["state"],
            int(row["year"]),
            row["type"],
            int(row["count"]),
            float(row["amount"])
        ))

        if len(batch) == batch_size:
            cursor.executemany(insert_query, batch)
            conn.commit()
            print(f"Inserted {i+1} rows")
            batch = []

    if batch:
        cursor.executemany(insert_query, batch)
        conn.commit()

    print("✅ Data inserted successfully")

except Exception as e:
    print("❌ Insert Error:", e)

finally:
    cursor.close()
    conn.close()
    print("Connection closed")