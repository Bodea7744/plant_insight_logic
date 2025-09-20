-- 🔧 Fix discovery_year to allow historical values
ALTER TABLE plant MODIFY COLUMN discovery_year INT NOT NULL;

-- 🌿 INSERT: Botanists
INSERT INTO botanist (name_botanist) VALUES
('Carl Linnaeus'), ('Jacquin');

-- 🌿 INSERT: Types
INSERT INTO type (name_type) VALUES
('Aromatic'), ('Ornamental'), ('Culinary'), ('Medicinal'), ('Oilseed'),
('Cereal'), ('Vegetable');

-- 🌿 INSERT: Climates
INSERT INTO climate (name_climate) VALUES
('Temperate'), ('Subtropical'), ('Warm'), ('Arid'), ('Tropical'), ('Cool');

-- 🌿 INSERT: Regions
INSERT INTO region (name_region) VALUES
('Mediterranean'), ('China'), ('India'), ('Arabian Peninsula'), ('North America'),
('Europe'), ('Mexico'), ('Ethiopia'), ('South America'), ('Persia'), ('Asia');

-- 🌿 INSERT: Plants
INSERT INTO plant (name_plant, discovery_year, growth_duration_days, cultivation_cost, market_value, botanist_id) VALUES
('Lavandula angustifolia', 1753, 90, 1200, 3500, 1),
('Rosa chinensis', 1768, 120, 1500, 4000, 2),
('Ocimum basilicum', 1753, 60, 800, 2000, 1),
('Aloe vera', 1768, 180, 1000, 3000, 1),
('Helianthus annuus', 1753, 100, 1100, 2500, 1),
('Mentha spicata', 1753, 70, 900, 2200, 1),
('Camellia sinensis', 1753, 150, 1300, 3800, 1),
('Zea mays', 1753, 90, 1000, 2700, 1),
('Coffea arabica', 1753, 240, 2000, 5000, 1),
('Papaver somniferum', 1753, 120, 1600, 4200, 1),
('Cucumis sativus', 1753, 60, 700, 1800, 1),
('Solanum lycopersicum', 1753, 80, 900, 2300, 1),
('Spinacia oleracea', 1753, 45, 600, 1500, 1),
('Allium cepa', 1753, 100, 950, 2600, 1),
('Brassica oleracea', 1753, 90, 850, 2100, 1);

-- 🌿 INSERT: Plant–Type relationships
INSERT INTO plant_type (plant_id, type_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
(6, 1), (7, 3), (8, 6), (9, 3), (10, 4),
(11, 7), (12, 7), (13, 7), (14, 7), (15, 7);

-- 🌿 INSERT: Plant–Climate relationships
INSERT INTO plant_climate (plant_id, climate_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 1),
(6, 1), (7, 2), (8, 3), (9, 5), (10, 1),
(11, 3), (12, 3), (13, 6), (14, 1), (15, 6);

-- 🌿 INSERT: Plant–Region relationships
INSERT INTO plant_region (plant_id, region_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
(6, 6), (7, 2), (8, 7), (9, 8), (10, 6),
(11, 3), (12, 9), (13, 10), (14, 11), (15, 6);

-- 🔄 UPDATE: Rename region 'India' to 'Republic of India'
UPDATE region
SET name_region = 'Republic of India'
WHERE name_region = 'India';

-- 🗑️ DELETE: Remove plants with growth duration < 60 days
DELETE FROM plant_type WHERE plant_id IN (
  SELECT plant_id FROM plant WHERE growth_duration_days < 60
);
DELETE FROM plant_climate WHERE plant_id IN (
  SELECT plant_id FROM plant WHERE growth_duration_days < 60
);
DELETE FROM plant_region WHERE plant_id IN (
  SELECT plant_id FROM plant WHERE growth_duration_days < 60
);
DELETE FROM plant WHERE growth_duration_days < 60;

-- 🔍 SELECT: Plants with growth duration between 120 and 150 days and cultivation cost > 1000
SELECT name_plant, growth_duration_days, cultivation_cost
FROM plant
WHERE growth_duration_days BETWEEN 120 AND 150
  AND cultivation_cost > 1000;
