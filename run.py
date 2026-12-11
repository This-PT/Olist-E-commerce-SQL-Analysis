import sys, duckdb
con = duckdb.connect("olist.duckdb")
sql = open(sys.argv[1]).read()
print(con.execute(sql).df().to_string())