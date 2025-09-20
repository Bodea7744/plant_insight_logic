# 🌱 Plant Insight Logic

Welcome to **Plant Insight Logic**, a modular SQL + Python repository designed to showcase real-world data analysis in the context of botanical research and agricultural economics. From schema design to strategic profit analysis, each module reflects professional structure, clean logic, and educational clarity — ideal for portfolio demonstrations, interviews, or future extensions.

---

## 🎯 Purpose

This repository captures the evolution of SQL and Python knowledge applied to plant data. From database creation to advanced analytics, each module demonstrates thoughtful separation of concerns, consistent naming, and scalable design.

You'll find tasks that demonstrate:
- SQL schema design and relational modeling  
- Data population and manipulation using SQL  
- Complex querying with aggregation, filtering, and subqueries  
- Python-based analysis with Pandas, Matplotlib, and Seaborn  
- Strategic insights into plant profitability, cost-value relationships, and regional performance  

---

## 🧩 Modules Included

Each folder contains a standalone educational module with its own `.sql` or `.py` scripts and dedicated README.

| 📁 Folder | 🔎 Description |
|-----------|----------------|
| `plant_insight_schema/` | Defines the full relational schema for `plant_db`, including all entities and relationships |
| `plant_data_operations/` | Populates the database with real plant data and performs updates, deletions, and test queries |
| `plant_data_queries/` | Contains 11 advanced SQL queries for analytical insights using aggregation, filtering, and text functions |
| `plant_data_analysis/` | Uses Python + Pandas to analyze average cultivation cost per plant type and generate visualizations |
| `plant_profit_analysis/` | Final project: strategic analysis of plant profitability, cost-value correlation, and regional performance |

---

## ▶️ How to Run

1. Ensure MySQL server is running and `plant_db` is created  
2. Run `.sql` scripts in MySQL Workbench to populate and query the database  
3. Install required Python libraries:
   ```bash
   pip install mysql-connector-python pandas matplotlib seaborn
   ```
4. Navigate to any Python module folder  
5. Run the main script via terminal:

   `python <script_name>.py`

6. View generated charts and console output with insights into plant economics

---

## 💡 Concepts & Technologies Used

- SQL: `CREATE`, `INSERT`, `UPDATE`, `DELETE`, `SELECT`, `JOIN`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`  
- Python 3: `mysql-connector-python`, `pandas`, `matplotlib`, `seaborn`, `getpass`  
- Data visualization: bar charts, scatter plots, regression lines  
- Correlation analysis: Pearson coefficient  
- Modular architecture with clean file separation and reusable logic  

---

## 👤 Author

**Name**: Marian-Daniel Bodea  
**Email**: bodea7744@gmail.com  
**GitHub**: [github.com/Bodea7744](https://github.com/Bodea7744)  
**LinkedIn**: [linkedin.com/in/marian-daniel-bodea](https://linkedin.com/in/marian-daniel-bodea)

---

## 📜 License

This repository is protected under the  
[Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)](https://creativecommons.org/licenses/by-nc-nd/4.0/)  

> Shared strictly for educational showcasing and portfolio presentation. Commercial reuse or modification is prohibited without prior written consent.
