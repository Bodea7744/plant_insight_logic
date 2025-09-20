# 🌿 Plant Profit Analysis

This Python script performs a strategic analysis of plant data stored in the `plant_db` MySQL database. It identifies the most profitable plant types, explores the relationship between cultivation cost and market value, and highlights the most valuable regions and individual plants. Designed as a final project, this module combines SQL querying with Python-based data visualization to support agricultural investment decisions.

## 📌 Key Features
- Connects securely to MySQL using `mysql-connector-python`
- Executes SQL queries to extract financial and regional plant data
- Converts query results into Pandas DataFrames
- Calculates Pearson correlation between cultivation cost and market value
- Generates four visualizations:
  - Top 3 most profitable plant types
  - Scatter plot of cultivation cost vs market value
  - Top 5 regions by average market value
  - Top 10 most valuable plants

## 🛠️ Technologies Used
- Python 3
- Libraries: `mysql-connector-python`, `pandas`, `matplotlib`, `seaborn`, `getpass`
- SQL for data aggregation and filtering
- Pandas for data manipulation and correlation analysis
- Matplotlib and Seaborn for visual storytelling

## ▶️ How to Run
1. Ensure MySQL server is running and `plant_db` is populated
2. Install required Python libraries:
   ```bash
   pip install mysql-connector-python pandas matplotlib seaborn
   ```
3. Navigate to the `plant_profit_analysis/` directory
4. Run the script with:
   ```bash
   python plant_profit_analysis.py
   ```
5. Enter your MySQL password when prompted
6. View the generated charts:
   - `top_plant_types.png`
   - `scatter_cost_vs_value.png`
   - `top_regions_by_value.png`
   - `top_valuable_plants.png`

## 💡 Skills Showcased
- SQL-to-Python integration
- Financial and regional data analysis
- Correlation measurement and interpretation
- Strategic visualization for decision-making
- Clean code structure and modular querying

## 📁 Project Structure
plant_profit_analysis/  
├── plant_profit_analysis.py  
├── top_plant_types.png  
├── scatter_cost_vs_value.png  
├── top_regions_by_value.png  
├── top_valuable_plants.png  
├── README.md  
└── .gitignore  

## 👤 Author
**Name**: Marian-Daniel Bodea  
**Email**: bodea7744@gmail.com  
**GitHub**: [github.com/Bodea7744](https://github.com/Bodea7744)  
**LinkedIn**: [linkedin.com/in/marian-daniel-bodea](https://linkedin.com/in/marian-daniel-bodea)

## ⚖️ License
This project is covered under the [Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)](https://creativecommons.org/licenses/by-nc-nd/4.0/). Shared for educational showcase purposes only and may not be reused commercially or modified without consent.