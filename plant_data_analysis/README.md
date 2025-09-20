# 🌿 Plant Data Analysis

This Python script connects to the `plant_db` MySQL database and analyzes the average cultivation cost of plants by type. It demonstrates how to integrate SQL queries with Python using Pandas and Matplotlib, enabling both statistical analysis and visual representation of agricultural data.

## 📌 Key Features
- Connects securely to MySQL using `mysql-connector-python`
- Executes SQL queries directly from Python
- Converts query results into a Pandas DataFrame
- Groups plants by type and calculates average cultivation cost
- Displays basic statistics using `describe()`
- Generates a bar chart showing average costs per plant type

## 🛠️ Technologies Used
- Python 3
- Libraries: `mysql-connector-python`, `pandas`, `matplotlib`, `getpass`
- SQL integration via cursor execution
- Data aggregation and grouping with Pandas
- Bar chart visualization with Matplotlib

## ▶️ How to Run
1. Ensure MySQL server is running and `plant_db` is populated
2. Install required Python libraries:
   ```bash
   pip install mysql-connector-python pandas matplotlib
   ```
3. Navigate to the `plant_data_analysis/` directory
4. Run the script with:
   ```bash
   python plant_data_analysis.py
   ```
5. Enter your MySQL password when prompted
6. View the generated chart:
   - `avg_cultivation_cost_by_type.png`

## 💡 Skills Showcased
- SQL-to-Python integration
- Data transformation and summarization with Pandas
- Grouped analysis and mean calculation
- Visual storytelling with Matplotlib
- Secure credential handling using `getpass`

## 📁 Project Structure
plant_data_analysis/  
├── plant_data_analysis.py  
├── avg_cultivation_cost_by_type.png  
├── README.md  
└── .gitignore  

## 👤 Author
**Name**: Marian-Daniel Bodea  
**Email**: bodea7744@gmail.com  
**GitHub**: [github.com/Bodea7744](https://github.com/Bodea7744)  
**LinkedIn**: [linkedin.com/in/marian-daniel-bodea](https://linkedin.com/in/marian-daniel-bodea)

## ⚖️ License
This project is covered under the [Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)](https://creativecommons.org/licenses/by-nc-nd/4.0/). Shared for educational showcase purposes only and may not be reused commercially or modified without consent.