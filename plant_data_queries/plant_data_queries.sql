-- 1️⃣ Plants with cultivation cost above the average
-- Finds all plants whose cultivation cost is higher than the average across all entries
SELECT name_plant, cultivation_cost
FROM plant
WHERE cultivation_cost > (
    SELECT AVG(cultivation_cost) FROM plant
);

-- 2️⃣ Number of plants per region
-- Counts how many plants are associated with each region
SELECT r.name_region, COUNT(pr.plant_id) AS plant_count
FROM region r
JOIN plant_region pr ON r.region_id = pr.region_id
GROUP BY r.name_region;

-- 3️⃣ Types with more than 5 plants
-- Filters plant types that are linked to more than 5 plants
SELECT t.name_type, COUNT(pt.plant_id) AS total
FROM type t
JOIN plant_type pt ON t.type_id = pt.type_id
GROUP BY t.name_type
HAVING COUNT(pt.plant_id) > 5;

-- 4️⃣ Top 10 plants by market value
-- Lists the 10 most valuable plants
SELECT name_plant, market_value
FROM plant
ORDER BY market_value DESC
LIMIT 10;

-- 5️⃣ 5 shortest growth duration plants
-- Lists the 5 plants with the shortest growth duration
SELECT name_plant, growth_duration_days
FROM plant
ORDER BY growth_duration_days ASC
LIMIT 5;

-- 6️⃣ Total market value of all plants
-- Calculates the total market value across all plants
SELECT SUM(market_value) AS total_market_value
FROM plant;

-- 7️⃣ Average growth duration
-- Calculates the average number of days for plant growth
SELECT AVG(growth_duration_days) AS average_growth_duration
FROM plant;

-- 8️⃣ Most expensive plant by cultivation cost
-- Finds the plant with the highest cultivation cost
SELECT name_plant, cultivation_cost
FROM plant
WHERE cultivation_cost = (
    SELECT MAX(cultivation_cost) FROM plant
);

-- 9️⃣ Least expensive plant by cultivation cost
-- Finds the plant with the lowest cultivation cost
SELECT name_plant, cultivation_cost
FROM plant
WHERE cultivation_cost = (
    SELECT MIN(cultivation_cost) FROM plant
);

-- 🔟 Plants with long names (more than 15 characters), shown in uppercase
-- Filters and transforms plant names with more than 15 characters
SELECT UPPER(name_plant) AS uppercase_name
FROM plant
WHERE LENGTH(name_plant) > 15;

-- 1️⃣1️⃣ First 5 characters of each plant name
-- Extracts the first 5 letters from each plant name
SELECT SUBSTRING(name_plant, 1, 5) AS name_start
FROM plant;
