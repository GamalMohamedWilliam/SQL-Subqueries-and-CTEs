create database assignment;
use assignment;

## Q1 ##
SELECT
c.company_name,
AVG(i.price) AS average_price
FROM company c
JOIN items i
ON c.company_id = i.company_id
GROUP BY c.company_id, c.company_name;
########################################
## Q2 ##
SELECT
c.company_name,
AVG(i.price) AS average_price
FROM company c
JOIN items i
ON c.company_id = i.company_id
GROUP BY c.company_id, c.company_name
HAVING AVG(i.price) > (
SELECT AVG(price)
FROM items
);
########################################

## Q3 ##

SELECT
item_id,
item_name,
price,
company_id
FROM items
WHERE price > (
SELECT AVG(price)
FROM items
);

########################################

## Q4 ##

SELECT
e.emp_id,
e.emp_fname,
e.emp_lname,
e.emp_dept AS dept_code
FROM employees e
JOIN departments d
ON e.emp_dept = d.dept_code
WHERE d.dept_budget > (
SELECT AVG(dept_budget)
FROM departments
);
########################################

## Q5 ##

WITH dept_counts AS (
SELECT
d.dept_code,
d.dept_name,
COUNT(e.emp_id) AS emp_count
FROM departments d
LEFT JOIN employees e
ON d.dept_code = e.emp_dept
GROUP BY d.dept_code, d.dept_name
)
SELECT
dept_code,
dept_name
FROM dept_counts
WHERE emp_count > (
SELECT AVG(emp_count)
FROM dept_counts
);
########################################

## Q6 ##

SELECT
i.item_id,
i.item_name,
i.price,
i.company_id
FROM items i
WHERE i.price < (
SELECT AVG(i2.price)
FROM items i2
WHERE i2.company_id = i.company_id
);
########################################

## Q7 ##

SELECT
d.dept_code,
d.dept_name,
COUNT(e.emp_id) AS employee_count
FROM departments d
LEFT JOIN employees e
ON d.dept_code = e.emp_dept
GROUP BY d.dept_code, d.dept_name
HAVING COUNT(e.emp_id) = 1;

########################################

## Q8 ##

WITH company_avgs AS (
SELECT
c.company_id,
c.company_name,
AVG(i.price) AS average_price
FROM company c
JOIN items i
ON c.company_id = i.company_id
GROUP BY c.company_id, c.company_name
)
SELECT
company_name,
average_price
FROM company_avgs
WHERE average_price = (
SELECT MIN(average_price)
FROM company_avgs
);
########################################

## Q9 ##

SELECT
e.emp_id,
e.emp_fname,
e.emp_lname,
e.emp_dept AS dept_code
FROM employees e
JOIN departments d
ON e.emp_dept = d.dept_code
WHERE d.dept_budget < (
SELECT AVG(dept_budget)
FROM departments
);
########################################




## Q1 ##
WITH avg_price AS (
SELECT AVG(price) AS avg_price
FROM items
)
SELECT
i.item_id,
i.item_name,
i.price,
i.company_id
FROM items i
CROSS JOIN avg_price a
WHERE i.price > a.avg_price;
######################

## Q2 ##
WITH item_counts AS (
SELECT
company_id,
COUNT(*) AS item_count
FROM items
GROUP BY company_id
)
SELECT
c.company_name,
COALESCE(ic.item_count, 0) AS item_count
FROM company c
LEFT JOIN item_counts ic
ON c.company_id = ic.company_id;
####################################

## Q3 ##
WITH company_avg AS (
SELECT
company_id,
AVG(price) AS avg_price
FROM items
GROUP BY company_id
)
SELECT
c.company_name,
ca.avg_price
FROM company c
JOIN company_avg ca
ON c.company_id = ca.company_id
WHERE ca.avg_price > 2000;
####################################

## Q4 ##
WITH emp_dept_cte AS (
    SELECT
        CONCAT(e.emp_fname, ' ', e.emp_lname) AS full_name,
        d.dept_name
    FROM employees e
    JOIN departments d
        ON e.emp_dept = d.dept_code
)
SELECT
    full_name,
    dept_name
FROM emp_dept_cte;
####################################

## Q5 ##
WITH dept_budget_avg AS (
SELECT AVG(dept_budget) AS avg_budget
FROM departments
)
SELECT
d.dept_code,
d.dept_name,
d.dept_budget
FROM departments d
CROSS JOIN dept_budget_avg a
WHERE d.dept_budget > a.avg_budget;
####################################

## Q6 ##
WITH dept_emp_count AS (
SELECT
emp_dept,
COUNT(*) AS emp_count
FROM employees
GROUP BY emp_dept
)
SELECT
d.dept_code,
d.dept_name,
dec_t.emp_count
FROM departments d
JOIN dept_emp_count dec_t
ON d.dept_code = dec_t.emp_dept
WHERE dec_t.emp_count > 1;
####################################

## Q7 ##
WITH comp_avg AS (
SELECT
company_id,
AVG(price) AS avg_price
FROM items
GROUP BY company_id
),
overall_avg AS (
SELECT AVG(avg_price) AS overall_avg_price
FROM comp_avg
)
SELECT
c.company_name,
ca.avg_price
FROM company c
JOIN comp_avg ca
ON c.company_id = ca.company_id
CROSS JOIN overall_avg oa
WHERE ca.avg_price < oa.overall_avg_price;
####################################

