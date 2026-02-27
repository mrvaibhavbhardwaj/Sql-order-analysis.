-- 1. Create Database and Use it
CREATE DATABASE IF NOT EXISTS project;
USE project;

-- 2. Create Orders Table
CREATE TABLE IF NOT EXISTS orders (
    Order_id VARCHAR(20) PRIMARY KEY,
    Customer_code VARCHAR(20),
    Placed_at DATETIME,
    Restaurant_id VARCHAR(10),
    Cuisine VARCHAR(20),
    Order_status VARCHAR(20),
    Promo_code_Name VARCHAR(20)
);

-- 3. Insert Sample Data
INSERT INTO orders VALUES 
('OF1900191801','UFDDN1991918XUY1','2025-01-01 15:30:20','KMKMH6787','Lebanese','Delivered','Tasty50'),
('OF1900191802','UFDDN1991918XUY1','2025-01-02 12:15:45','LEBANESE2','Lebanese','Delivered',NULL),
('OF1900191803','UFDDN1991918XUY1','2025-01-10 18:45:30','PIZZA123','Italian','Cancelled','HUNGRY20'),
('OF1900191804','UFDDN1991918XUY1','2025-01-15 19:20:15','ITALIAN2','Italian','Delivered',NULL),
('OF1900191805','UFDDN1991918XUY1','2025-01-20 11:30:00','BURGER99','American','Delivered',NULL),
('OF1900191806','ABC1234567890XYZ','2025-01-01 08:45:00','AMERICAN2','American','Delivered','NEWUSER'),
('OF1900191807','ABC1234567890XYZ','2025-01-05 13:20:00','TACO789','Mexican','Delivered',NULL),
('OF1900191808','DEF9876543210XYZ','2025-01-02 09:15:00','MEXICAN2','Mexican','Delivered','FIRSTORDER'),
('OF1900191809','GHI5678901234XYZ','2025-01-03 14:30:00','SUSHI456','Japanese','Delivered','NEWUSER'),
('OF1900191810','JKL3456789012XYZ','2025-01-04 12:00:00','JAPANESE2','Japanese','Delivered','FIRSTORDER'),
('OF1900191811','MNO7890123456XYZ','2025-01-05 19:45:00','KMKMH6787','Lebanese','Delivered',NULL),
('OF1900191812','PQR1234567890ABC','2025-01-06 11:30:00','LEBANESE2','Lebanese','Delivered','NEWUSER'),
('OF1900191813','STU9876543210ABC','2025-01-07 13:15:00','PIZZA123','Italian','Delivered',NULL),
('OF1900191814','VWX5678901234ABC','2025-01-08 18:00:00','ITALIAN2','Italian','Delivered','FIRSTORDER'),
('OF1900191815','YZA3456789012ABC','2025-01-09 12:45:00','BURGER99','American','Delivered',NULL),
('OF1900191816','BCD7890123456ABC','2025-01-10 20:15:00','AMERICAN2','American','Delivered','NEWUSER'),
('OF1900191817','EFG1234567890DEF','2025-01-11 09:30:00','TACO789','Mexican','Delivered',NULL),
('OF1900191818','HIJ9876543210DEF','2025-01-12 14:45:00','MEXICAN2','Mexican','Delivered','FIRSTORDER'),
('OF1900191819','KLM5678901234DEF','2025-01-13 17:30:00','SUSHI456','Japanese','Delivered',NULL),
('OF1900191820','NOP3456789012DEF','2025-01-14 12:15:00','JAPANESE2','Japanese','Delivered',NULL),
('OF1900191821','QRS7890123456DEF','2025-01-15 19:00:00','KMKMH6787','Lebanese','Delivered','NEWUSER'),
('OF1900191822','TUV1234567890GHI','2025-01-16 10:45:00','LEBANESE2','Lebanese','Delivered',NULL),
('OF1900191823','WXY9876543210GHI','2025-01-17 15:30:00','PIZZA123','Italian','Delivered','FIRSTORDER'),
('OF1900191824','ZAB5678901234GHI','2025-01-18 18:15:00','ITALIAN2','Italian','Delivered',NULL),
('OF1900191825','CDE3456789012GHI','2025-01-19 11:00:00','BURGER99','American','Delivered',NULL),
('OF1900191826','FGH7890123456GHI','2025-01-20 20:45:00','AMERICAN2','American','Delivered','NEWUSER'),
('OF1900191827','IJK1234567890JKL','2025-01-21 09:15:00','TACO789','Mexican','Delivered',NULL),
('OF1900191828','LMN9876543210JKL','2025-01-22 14:30:00','MEXICAN2','Mexican','Delivered','FIRSTORDER'),
('OF1900191829','OPQ5678901234JKL','2025-01-23 17:45:00','SUSHI456','Japanese','Delivered',NULL),
('OF1900191830','RST3456789012JKL','2025-01-24 12:30:00','JAPANESE2','Japanese','Delivered',NULL),
('OF1900191831','UVW7890123456JKL','2025-01-25 19:15:00','KMKMH6787','Lebanese','Delivered','NEWUSER'),
('OF1900191832','XYZ1234567890MNO','2025-01-26 10:00:00','LEBANESE2','Lebanese','Delivered',NULL),
('OF1900191833','ABC9876543210MNO','2025-01-27 15:15:00','PIZZA123','Italian','Delivered','FIRSTORDER'),
('OF1900191834','DEF5678901234MNO','2025-01-28 18:30:00','ITALIAN2','Italian','Delivered',NULL),
('OF1900191835','GHI3456789012MNO','2025-01-29 11:45:00','BURGER99','American','Delivered',NULL),
('OF1900191836','JKL7890123456MNO','2025-01-30 20:00:00','AMERICAN2','American','Delivered','NEWUSER');

-- Query 1: Top 3 Outlets by Cuisine
WITH cte AS (
    SELECT Cuisine, Restaurant_id, COUNT(*) AS no_of_orders
    FROM orders
    GROUP BY Cuisine, Restaurant_id
)
SELECT *
FROM (
    SELECT *, ROW_NUMBER() OVER(PARTITION BY Cuisine ORDER BY no_of_orders DESC) AS rn
    FROM cte
) a
WHERE rn <= 3;

-- Query 2: Daily New Customer Count
WITH cte AS (
    SELECT Customer_code, CAST(MIN(Placed_at) AS DATE) AS first_order_date
    FROM orders
    GROUP BY Customer_code
)
SELECT first_order_date, COUNT(*) AS no_of_new_customers
FROM cte
GROUP BY first_order_date
ORDER BY first_order_date;

-- Query 3: Jan 2025 Customers with Only 1 Order
SELECT Customer_code, COUNT(*) AS no_of_orders
FROM orders
WHERE MONTH(Placed_at)=1 AND YEAR(Placed_at)=2025
  AND Customer_code NOT IN (
      SELECT DISTINCT Customer_code
      FROM orders
      WHERE NOT (MONTH(Placed_at)=1 AND YEAR(Placed_at)=2025)
  )
GROUP BY Customer_code
HAVING COUNT(*)=1;

-- Customers with no orders in the last 7 days, acquired 1 month ago, first order on promo
WITH cte AS (
    SELECT Customer_code,
           MIN(Placed_at) AS first_order_date,
           MAX(Placed_at) AS latest_order_date
    FROM orders
    GROUP BY Customer_code
)
SELECT cte.*, o.Promo_code_Name AS first_order_promo
FROM cte
INNER JOIN orders o
    ON cte.Customer_code = o.Customer_code
   AND cte.first_order_date = o.Placed_at
WHERE latest_order_date < DATE_SUB(NOW(), INTERVAL 7 DAY)
  AND first_order_date < DATE_SUB(NOW(), INTERVAL 1 MONTH)
  AND o.Promo_code_Name IS NOT NULL;

-- Query 5: Every Third Order Customers (For Today) in MySQL
WITH cte AS (
    SELECT *,
           ROW_NUMBER() OVER(PARTITION BY Customer_code ORDER BY Placed_at) AS order_number
    FROM orders
)
SELECT *
FROM cte
WHERE order_number % 3 = 0
  AND DATE(Placed_at) = CURDATE();

-- Query 6: Customers with More Than 1 Order, All on Promo
SELECT Customer_code, COUNT(*) AS no_of_orders, COUNT(Promo_code_Name) AS promo_orders
FROM orders
GROUP BY Customer_code
HAVING COUNT(*)>1 AND COUNT(*)=COUNT(Promo_code_Name);

-- Query 7: Percent of Customers Acquired Organically in Jan 2025
WITH cte AS (
    SELECT *, ROW_NUMBER() OVER(PARTITION BY Customer_code ORDER BY Placed_at) AS rn
    FROM orders
    WHERE MONTH(Placed_at)=1
)
SELECT COUNT(CASE WHEN rn=1 AND Promo_code_Name IS NULL THEN Customer_code END)*100.0/COUNT(DISTINCT Customer_code) AS percent_organic
FROM cte;