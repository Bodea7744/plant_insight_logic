-- Create the database
CREATE DATABASE plant_db;
USE plant_db;

-- Table: Type
CREATE TABLE type (
    type_id INT PRIMARY KEY AUTO_INCREMENT,
    name_type VARCHAR(50) NOT NULL
);

-- Table: Botanist
CREATE TABLE botanist (
    botanist_id INT PRIMARY KEY AUTO_INCREMENT,
    name_botanist VARCHAR(100) NOT NULL
);

-- Table: Climate
CREATE TABLE climate (
    climate_id INT PRIMARY KEY AUTO_INCREMENT,
    name_climate VARCHAR(50) NOT NULL
);

-- Table: Region
CREATE TABLE region (
    region_id INT PRIMARY KEY AUTO_INCREMENT,
    name_region VARCHAR(50) NOT NULL
);

-- Table: Plant
CREATE TABLE plant (
    plant_id INT PRIMARY KEY AUTO_INCREMENT,
    name_plant VARCHAR(255) NOT NULL,
    discovery_year YEAR NOT NULL,
    growth_duration_days INT NOT NULL,
    cultivation_cost DECIMAL(15,2),
    market_value DECIMAL(15,2),
    botanist_id INT,
    FOREIGN KEY (botanist_id) REFERENCES botanist(botanist_id)
);

-- M:N relationship between Plant and Type
CREATE TABLE plant_type (
    plant_id INT,
    type_id INT,
    PRIMARY KEY (plant_id, type_id),
    FOREIGN KEY (plant_id) REFERENCES plant(plant_id),
    FOREIGN KEY (type_id) REFERENCES type(type_id)
);

-- M:N relationship between Plant and Climate
CREATE TABLE plant_climate (
    plant_id INT,
    climate_id INT,
    PRIMARY KEY (plant_id, climate_id),
    FOREIGN KEY (plant_id) REFERENCES plant(plant_id),
    FOREIGN KEY (climate_id) REFERENCES climate(climate_id)
);

-- M:N relationship between Plant and Region
CREATE TABLE plant_region (
    plant_id INT,
    region_id INT,
    PRIMARY KEY (plant_id, region_id),
    FOREIGN KEY (plant_id) REFERENCES plant(plant_id),
    FOREIGN KEY (region_id) REFERENCES region(region_id)
);

-- Verification commands
SHOW TABLES;
DESCRIBE plant;
DESCRIBE plant_type;
DESCRIBE plant_climate;
DESCRIBE plant_region;
