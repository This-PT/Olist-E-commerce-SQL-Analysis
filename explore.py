import duckdb
con = duckdb.connect("olist.duckdb")

for t in ["orders", "order_items", "customers", "products",
          "sellers", "payments", "reviews", "category_translation"]:
    cols = con.execute(f"SELECT * FROM {t} LIMIT 0").df().columns.tolist()
    print(t, ":", cols)
    print()