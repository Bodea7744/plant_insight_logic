# 🌿 Plant Insight Schema

This SQL script defines the relational structure for a botanical data management system. It models key entities such as plants, botanists, climates, regions, and types, and establishes normalized relationships between them. Designed as a foundational schema for agricultural or botanical research, this module demonstrates proper use of primary and foreign keys, many-to-many relationships, and scalable table design in MySQL.

## 📌 Key Features
- Creates a dedicated database: `plant_db`
- Defines core entities:
  - `Plant`, `Botanist`, `Type`, `Climate`, `Region`
- Implements:
  - Many-to-many relationships via link tables
  - Foreign key constraints for referential integrity
- Uses:
  - Appropriate SQL data types (`VARCHAR`, `INT`, `DECIMAL`, `YEAR`)
  - `AUTO_INCREMENT` for surrogate keys
- Includes:
  - Verification commands (`SHOW TABLES`, `DESCRIBE`)
  - Clean structure for future data insertion and querying

## 🛠️ Technologies Used
- MySQL Workbench
- SQL DDL commands: `CREATE DATABASE`, `CREATE TABLE`, `FOREIGN KEY`
- Data types: `VARCHAR`, `INT`, `DECIMAL`, `YEAR`
- Referential integrity: `PRIMARY KEY`, `FOREIGN KEY`
- Schema normalization and modular table design

## ▶️ How to Run
1. Open MySQL Workbench
2. Copy and paste the contents of `plant_insight_schema.sql`
3. Execute the script to create the database and tables
4. Use:

   ```sql
   SHOW TABLES;
   DESCRIBE plant;
   ```

   to verify structure

## 💡 Skills Showcased
- Relational database modeling
- Entity-relationship translation into SQL
- Normalization and modular schema design
- Foreign key implementation and cascading logic
- Use of link tables for many-to-many relationships

## 📁 Project Structure
plant_insight_schema/  
  ├── plant_insight_schema.sql  
  ├── plant_conceptual_diagram.drawio  
  ├── plant_logic_diagram.drawio 
  ├── plants_catalog.xlsx  
  ├── README.md  
  └── .gitignore  

## 👤 Author
**Name**: Marian-Daniel Bodea  
**Email**: bodea7744@gmail.com  
**GitHub**: [github.com/Bodea7744](https://github.com/Bodea7744)  
**LinkedIn**: [linkedin.com/in/marian-daniel-bodea](https://linkedin.com/in/marian-daniel-bodea)

## ⚖️ License
This project is covered under the [Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)](https://creativecommons.org/licenses/by-nc-nd/4.0/). Shared for educational showcase purposes only and may not be reused commercially or modified without consent.