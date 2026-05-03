import pandas as pd
import sqlite3

# Load cleaned data
df = pd.read_csv('output/cleaned_unicorn_data.csv')

# Create SQLite database
conn = sqlite3.connect('output/unicorn.db')

# Load dataframe into database
df.to_sql('unicorns', conn, if_exists='replace', index=False)

conn.close()
print("Done! Database created.")