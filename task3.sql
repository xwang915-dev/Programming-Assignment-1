DROP DATABASE IF EXISTS hw_prog_1;
CREATE DATABASE hw_prog_1;
USE hw_prog_1;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    manager_id INT,
    position VARCHAR(50)
);


INSERT INTO Employee VALUES
(1, 'Alice', NULL, 'CEO'),        
(2, 'Bob', 1, 'CTO'),            
(3, 'Carol', 1, 'CFO'),           
(4, 'Dave', 2, 'Senior Engineer'),
(5, 'Eve', 2, 'Engineer'),        
(6, 'Frank', 3, 'Accountant'),    
(7, 'Grace', 4, 'Intern');


-- Task 3.1: Find all subordinates of Bob, ordered by emp_id in ascending order.
WITH RECURSIVE Subordinates AS (
    -- Base case: Start with Bob
    SELECT emp_id, name, manager_id, position
    FROM Employee
    WHERE name = 'Bob'
    
    UNION ALL
    
    -- Recursive case: Find employees who report to someone already in the result
    SELECT e.emp_id, e.name, e.manager_id, e.position
    FROM Employee e
    INNER JOIN Subordinates s ON e.manager_id = s.emp_id
)
SELECT emp_id, name, manager_id, position
FROM Subordinates
WHERE name != 'Bob'  -- Exclude Bob himself, only show subordinates
ORDER BY emp_id ASC;


-- Task 3.2: Find the chain of managers above Grace, ordered by emp_id in ascending order
WITH RECURSIVE ManagerChain AS (
    -- Base case: Start with Grace
    SELECT emp_id, name, manager_id, position
    FROM Employee
    WHERE name = 'Grace'
    
    UNION ALL
    
    -- Recursive case: Find the manager of the current employee
    SELECT e.emp_id, e.name, e.manager_id, e.position
    FROM Employee e
    INNER JOIN ManagerChain m ON e.emp_id = m.manager_id
)
SELECT emp_id, name, manager_id, position
FROM ManagerChain
WHERE name != 'Grace'  -- Exclude Grace herself, only show managers
ORDER BY emp_id ASC;


-- Task 3.3: Assign levels to all employees relative to CEO, ordered by level in ascending order.
WITH RECURSIVE EmployeeLevel AS (
    -- Base case: CEO has level 0
    SELECT emp_id, name, manager_id, position, 0 AS level
    FROM Employee
    WHERE manager_id IS NULL
    
    UNION ALL
    
    -- Recursive case: Each employee's level is their manager's level + 1
    SELECT e.emp_id, e.name, e.manager_id, e.position, el.level + 1
    FROM Employee e
    INNER JOIN EmployeeLevel el ON e.manager_id = el.emp_id
)
SELECT emp_id, name, manager_id, position, level
FROM EmployeeLevel
ORDER BY level ASC;