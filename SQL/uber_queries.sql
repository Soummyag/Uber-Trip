Select *
From uber
Limit 20;

-- Total Trips per Month
SELECT month, SUM(trips) AS total_trips
FROM uber
GROUP BY month
ORDER BY total_trips DESC;

-- Total trips per Day
SELECT date, SUM(trips) AS total_trips
FROM uber
GROUP BY date
ORDER BY date;

-- Average Number of Active Vehicles per Base
SELECT dispatching_base_number, AVG(active_vehicles) AS avg_active_vehicles
FROM uber
GROUP BY dispatching_base_number
ORDER BY avg_active_vehicles DESC;

-- Day with the highest number of trips
SELECT date, SUM(trips) AS total_trips
FROM uber
GROUP BY date
ORDER BY total_trips DESC
LIMIT 1;

--Weekday with the highest number of Trips
SELECT weekday, SUM(trips) AS total_trips
FROM uber
GROUP BY weekday
ORDER BY total_trips DESC;

-- Compare trips by dispatching base number
SELECT dispatching_base_number, SUM(trips) AS total_trips
FROM uber
GROUP BY dispatching_base_number
ORDER BY total_trips DESC;

-- Find days with more than 20,000 trips
SELECT date, SUM(trips) AS total_trips
FROM uber
GROUP BY date
HAVING SUM(trips) > 20000
ORDER BY total_trips DESC;

-- Trips vs Active Vehicles Correlation Helper Query
SELECT date, active_vehicles, trips
FROM uber
ORDER BY date;

-- Which base number has the highest average trips per day?
SELECT dispatching_base_number,
       AVG(trips) AS avg_daily_trips
FROM uber
GROUP BY dispatching_base_number
ORDER BY avg_daily_trips DESC;





