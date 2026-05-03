import sqlite3
import pandas as pd

conn = sqlite3.connect('output/unicorn.db')

query = open('scripts/02_analysis.sql').read()

result = pd.read_sql_query(query, conn)
print(result)

conn.close()