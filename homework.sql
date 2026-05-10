-- Write a FULL OUTER JOIN to show all drivers and all cars in one result set
SELECT d.name AS driver_name, c.model
FROM drivers d FULL OUTER JOIN cars c ON c.id = d.car_id;

-- From the full-outer result, find only the unmatched rows on EITHER side — drivers with no car AND cars with no driver — add a WHERE clause
SELECT d.name AS driver_name, c.model
FROM drivers d FULL OUTER JOIN cars c ON c.id = d.car_id
WHERE (d.name IS NOT NULL AND c.model IS NULL) OR ( c.model IS NOT NULL AND d.name IS NULL);

-- Use COALESCE to replace NULL car prices with 0 for drivers who have no car assigned
SELECT * , COALESCE(c.price ,0)
FROM drivers d FULL OUTER JOIN cars c ON c.id = d.car_id

-- Which single join type lets you find drivers WITHOUT a car AND cars WITHOUT a driver in one query?
-- answr - FULL OUTER JOIN
