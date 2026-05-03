-- יצירת טבלת מחלקות (הטבלה הימנית)
CREATE TABLE departments (
    id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    budget INT
);

INSERT INTO departments (id, dept_name, budget)
VALUES(1, 'Engineering', 150000),
(2, 'Marketing', 80000),
(3, 'Sales', 60000),
(4, 'HR', 45000);

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT
);
-- הכנסת נתונים לטבלת המחלקות-- הכנסת נתונים לטבלת העובדים
INSERT INTO employees (id, name, dept_id)
VALUES (1, 'Dana', 1),
(2, 'Omar', 2),
(3, 'Noa', 1),
(4, 'Liam', 3),
(5, 'Rina', NULL),
(6, 'Kai', 2);

------------- INNER JOIN --------------

-- Show each employee's name and their department name using INNER JOIN sorted by employee name
 SELECT e.name, d.dept_name
 FROM employees e
 INNER JOIN departments d ON e.dept_id = d.id
 ORDER BY e.name;
 
 -- Show only employees in departments with a budget above 70,000
 SELECT e.name, d.dept_name, d.budget
 FROM employees e
 INNER JOIN departments d ON e.dept_id = d.id
 WHERE d.budget > 70000 ;
 
 -- Show the average salary per department name - use GROUP BY with INNER JOIN
 SELECT d.dept_name, AVG(d.budget) 
 FROM departments d INNER JOIN  employees e ON e.dept_id = d.id
 GROUP BY d.dept_name;
 
 -- Count how many employees are in each department name, sorted highest first
 SELECT d.dept_name, COUNT(e.id) AS amount_of_amployees
 FROM departments d INNER JOIN  employees e ON e.dept_id = d.id
 GROUP BY d.dept_name
 ORDER BY amount_of_amployees DESC;



------------- LRFT JOIN --------------

CREATE TABLE cars (
  id    INTEGER PRIMARY KEY,
  model TEXT    NOT NULL,
  price REAL    NOT NULL
);

INSERT INTO cars VALUES
  (1,'Toyota Corolla',22000),
  (2,'Honda Civic',24000),
  (3,'Ford Focus',19000),
  (4,'Tesla Model 3',42000);

CREATE TABLE drivers (
  id     INTEGER PRIMARY KEY,
  name   TEXT    NOT NULL,
  car_id INTEGER,
  FOREIGN KEY (car_id) REFERENCES cars(id)
);

INSERT INTO drivers VALUES
  (1,'Dana',1),
  (2,'Omar',2),
  (3,'Noa',NULL),
  (4,'Liam',3),
  (5,'Rina',NULL);
  
-- Show all drivers with their car model name (NULL if they have no car)
SELECT d.name, c.model
FROM drivers d LEFT JOIN cars c ON d.car_id = c.id;

-- Find drivers who have no car using IS NULL
SELECT d.name
FROM drivers d LEFT JOIN cars c ON d.car_id = c.id
WHERE c.id IS NULL;

-- Show cars that have no driver ownership
SELECT c.model
FROM cars c LEFT JOIN drivers d ON d.car_id = c.id
WHERE d.name IS NULL;

-- Show all departments with their employee count, including departments with 0 employees — use departments LEFT JOIN employees + COUNT
SELECT d.dept_name, COUNT(e.id) AS amount_of_amployees
FROM departments d LEFT JOIN employees e ON e.dept_id = d.id
GROUP BY d.dept_name;

-- Use COALESCE to replace NULL budget with 0 for employees with no department
SELECT e.name, COALESCE(d.budget, 0)
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.id;
 
