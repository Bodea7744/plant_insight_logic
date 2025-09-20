# 🌿 Plant Data Operations

This SQL script performs structured data manipulation within a botanical database system. It populates the `plant_db` schema with representative entries, establishes relationships between entities, and demonstrates core SQL operations such as `INSERT`, `UPDATE`, `DELETE`, and `SELECT`. Designed as a foundational exercise, this module showcases how to manage and query normalized plant-related data in MySQL.

## 📌 Key Features
- Initializes core entities:
  - `Botanist`, `Type`, `Climate`, `Region`, `Plant`
- Populates:
  - 15 plant records with detailed attributes
  - Many-to-many relationships via link tables
- Executes:
  - Update operation to rename a region
  - Delete operation to remove plants with short growth duration
  - Select query to filter plants by duration and cost

## 🛠️ Technologies Used
- MySQL Workbench
- SQL DDL & DML commands: `CREATE`, `ALTER`, `INSERT`, `UPDATE`, `DELETE`, `SELECT`
- Data types: `VARCHAR`, `INT`, `DECIMAL`
- Foreign key constraints and relational integrity
- Subqueries and conditional filtering

## ▶️ How to Run
1. Open MySQL Workbench
2. Ensure the database `plant_db` is created and active
3. Run the script `plant_data_operations.sql`
4. Use:

   ```sql
   SHOW TABLES;
   SELECT * FROM plant;
   ```

   to verify data insertion and relationships

## 💡 Skills Showcased
- Relational data modeling and normalization
- SQL data manipulation and integrity enforcement
- Use of many-to-many relationships via junction tables
- Conditional filtering with subqueries
- Update and delete operations with safe constraints

## 📁 Project Structure
plant_data_operations/  
├── plant_data_operations.sql  
├── README.md  
└── .gitignore  

## 👤 Author
**Name**: Marian-Daniel Bodea  
**Email**: bodea7744@gmail.com  
**GitHub**: [github.com/Bodea7744](https://github.com/Bodea7744)  
**LinkedIn**: [linkedin.com/in/marian-daniel-bodea](https://linkedin.com/in/marian-daniel-bodea)

## ⚖️ License
This project is covered under the [Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)](https://creativecommons.org/licenses/by-nc-nd/4.0/). Shared for educational showcase purposes only and may not be reused commercially or modified without consent.