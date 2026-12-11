import duckdb

con = duckdb.connect("olist.duckdb")

files = {
    "orders":      "olist_orders_dataset.csv",
    "order_items": "olist_order_items_dataset.csv",
    "customers":   "olist_customers_dataset.csv",
    "products":    "olist_products_dataset.csv",
    "sellers":     "olist_sellers_dataset.csv",
    "payments":    "olist_order_payments_dataset.csv",
    "reviews":     "olist_order_reviews_dataset.csv",
    "category_translation": "product_category_name_translation.csv",
}

for table, file in files.items():
    con.execute(f"CREATE OR REPLACE TABLE {table} AS SELECT * FROM read_csv_auto('data/{file}')")
    count = con.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
    print(table, count)