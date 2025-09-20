# Analyze the average cultivation cost of plants by type

import mysql.connector
import pandas as pd
import matplotlib.pyplot as plt
import getpass

# Securely prompt for the MySQL password
password = getpass.getpass("Enter MySQL password: ")

# Connect to the database
try:
    conn = mysql.connector.connect(
        host="localhost",
        user="root",
        password=password,
        database="plant_db"
    )
    cursor = conn.cursor()
    print("Connected to plant_db.")
except mysql.connector.Error as err:
    print(f"Connection error: {err}")
    exit()

# SQL query: plant types and cultivation costs
query = """
SELECT t.name_type, p.cultivation_cost
FROM plant p
JOIN plant_type pt ON p.plant_id = pt.plant_id
JOIN type t ON pt.type_id = t.type_id;
"""
cursor.execute(query)
results = cursor.fetchall()

# Convert to DataFrame
df = pd.DataFrame(results, columns=["Type", "Cultivation Cost"])

# Group and compute average cultivation cost per type
grouped = df.groupby("Type").mean().sort_values("Cultivation Cost", ascending=False)
print("\nAverage cultivation cost per plant type:\n", grouped)

# Basic statistics
print("\nBasic statistics:\n", df.describe())

# Visualization with Matplotlib
fig, ax = plt.subplots(figsize=(10, 6))
grouped.plot(kind="bar", ax=ax, legend=False, color="mediumorchid")
ax.set_title("Average Cultivation Cost per Plant Type")
ax.set_xlabel("Plant Type")
ax.set_ylabel("Average Cost")
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig("avg_cultivation_cost_by_type.png")
plt.show()

# Close connection
cursor.close()
conn.close()
print("Connection closed.")
