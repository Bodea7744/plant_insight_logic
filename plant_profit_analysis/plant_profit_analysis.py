# Plant Profit Analytics

import mysql.connector
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import getpass

# 🔐 Connect to the database
password = getpass.getpass("Enter MySQL password: ")
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password=password,
    database="plant_db"
)

# 1️⃣ Top 3 most profitable plant types
query_types = """
SELECT t.name_type, SUM(p.market_value) AS total_value
FROM plant p
JOIN plant_type pt ON p.plant_id = pt.plant_id
JOIN type t ON pt.type_id = t.type_id
GROUP BY t.name_type
ORDER BY total_value DESC
LIMIT 3;
"""
df_types = pd.read_sql(query_types, conn)
print("\nTop 3 most profitable plant types:\n", df_types)

plt.figure(figsize=(8,5))
plt.bar(df_types['name_type'], df_types['total_value'], color='mediumseagreen')
plt.title("Top 3 Most Profitable Plant Types")
plt.xlabel("Plant Type")
plt.ylabel("Total Market Value")
plt.tight_layout()
plt.savefig("top_plant_types.png")
plt.close()

# 2️⃣ Cultivation cost vs market value + regression line
query_cost_value = "SELECT cultivation_cost, market_value FROM plant;"
df_cost_value = pd.read_sql(query_cost_value, conn)

plt.figure(figsize=(7,5))
sns.regplot(x='cultivation_cost', y='market_value', data=df_cost_value,
            scatter_kws={'alpha':0.6}, line_kws={'color':'blue'})
plt.title("Cultivation Cost vs Market Value")
plt.xlabel("Cultivation Cost")
plt.ylabel("Market Value")
plt.tight_layout()
plt.savefig("scatter_cost_vs_value.png")
plt.close()

correlation = df_cost_value[['cultivation_cost', 'market_value']].corr().iloc[0,1]
print(f"\nPearson correlation between cultivation cost and market value: {correlation:.2f}")

# 3️⃣ Top 5 regions by average market value
query_regions = """
SELECT r.name_region, AVG(p.market_value) AS avg_value
FROM plant p
JOIN plant_region pr ON p.plant_id = pr.plant_id
JOIN region r ON pr.region_id = r.region_id
GROUP BY r.name_region
ORDER BY avg_value DESC
LIMIT 5;
"""
df_regions = pd.read_sql(query_regions, conn)
print("\nTop 5 regions by average market value:\n", df_regions)

plt.figure(figsize=(8,5))
sns.barplot(data=df_regions, x='avg_value', y='name_region', palette='viridis')
plt.title("Top 5 Regions by Average Market Value")
plt.xlabel("Average Market Value")
plt.ylabel("Region")
plt.tight_layout()
plt.savefig("top_regions_by_value.png")
plt.close()

# 4️⃣ Top 10 most valuable plants
query_top_plants = """
SELECT name_plant, market_value
FROM plant
ORDER BY market_value DESC
LIMIT 10;
"""
df_top_plants = pd.read_sql(query_top_plants, conn)
print("\nTop 10 most valuable plants:\n", df_top_plants)

plt.figure(figsize=(9,6))
plt.barh(df_top_plants['name_plant'][::-1], df_top_plants['market_value'][::-1], color='salmon')
plt.title("Top 10 Most Valuable Plants")
plt.xlabel("Market Value")
plt.ylabel("Plant Name")
plt.tight_layout()
plt.savefig("top_valuable_plants.png")
plt.close()

# 🔒 Close connection
conn.close()
print("\nConnection closed.")
