
import pandas as pd
import sqlite3

# 1. Load the CSV file
df = pd.read_csv(r"C:\Users\samar\Downloads\sales_data.csv\sales_data.csv")
# 2. Inspect the dataset
print("First 5 rows:")
print(df.head())

print("\nDataset shape (rows, columns):")
print(df.shape)

print("\nMissing values:")
print(df.isnull().sum())

print("\nColumn names:")
print(df.columns.tolist())

# 3. Connect to SQLite database
conn = sqlite3.connect("retail.db")

# 4. Store the DataFrame in SQLite
df.to_sql(
    "retail_sales",
    conn,
    if_exists="replace",
    index=False
)

print("\nTable created successfully!")

# 5. Verify that the data was transferred
result = pd.read_sql_query(
    "SELECT COUNT(*) AS total_rows FROM retail_sales",
    conn
)
print(result)

# 6. Check the table structure
schema = pd.read_sql_query(
    "PRAGMA table_info(retail_sales)",
    conn
)
print("\nTable schema:")
print(schema)

conn.close()
