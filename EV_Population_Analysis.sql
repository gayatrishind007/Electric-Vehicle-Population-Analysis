-- Electric Vehicle Population Analysis
-- Database: MySQL

USE ev_analysis;

-- 1. Total vehicle records
SELECT COUNT(*) AS total_records
FROM electric_vehicles;

-- 2. Check duplicate vehicle IDs
SELECT
    COUNT(*) - COUNT(DISTINCT dol_vehicle_id) AS duplicate_ids
FROM electric_vehicles;

-- 3. Top 10 counties by EV population
SELECT county, COUNT(*) AS total_vehicles
FROM electric_vehicles
WHERE county IS NOT NULL
GROUP BY county
ORDER BY total_vehicles DESC
LIMIT 10;

-- 4. Top 10 manufacturers
SELECT make, COUNT(*) AS total_vehicles
FROM electric_vehicles
GROUP BY make
ORDER BY total_vehicles DESC
LIMIT 10;

-- 5. BEV vs PHEV distribution
SELECT electric_vehicle_type, COUNT(*) AS total_vehicles
FROM electric_vehicles
GROUP BY electric_vehicle_type
ORDER BY total_vehicles DESC;

-- 6. EV population by model year
SELECT model_year, COUNT(*) AS total_vehicles
FROM electric_vehicles
GROUP BY model_year
ORDER BY model_year;

-- 7. Top 10 vehicle models
SELECT make, model, COUNT(*) AS total_vehicles
FROM electric_vehicles
GROUP BY make, model
ORDER BY total_vehicles DESC
LIMIT 10;

-- 8. Average electric range by manufacturer
SELECT make, ROUND(AVG(electric_range), 2) AS average_range
FROM electric_vehicles
WHERE electric_range > 0
GROUP BY make
ORDER BY average_range DESC
LIMIT 10;

-- 9. Clean alternative fuel vehicle eligibility
SELECT cafv_eligibility, COUNT(*) AS total_vehicles
FROM electric_vehicles
GROUP BY cafv_eligibility
ORDER BY total_vehicles DESC;