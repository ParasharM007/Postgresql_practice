-- SQL FLOW:- 
-- 1. FROM
-- 2. WHERE
-- 3. GROUP BY
-- 4. HAVING
-- 5. SELECT
-- 6. DISTINCT
-- 7. ORDER BY
-- 8. LIMIT


-- CREATE DATABASE School;

-- DROP DATABASE Students;


-- CREATE TABLE IF NOT EXISTS students(
--     id INTEGER ,
--     name TEXT

-- )

-- DROP TABLE IF EXISTS students;

-- ALTER TABLE students ADD COLUMN address TEXT;

-- ALTER TABLE students DROP COLUMN address

-- ALTER TABLE students
-- RENAME address to homeaddress;


-- ALTER TABLE students
-- ALTER COLUMN homeaddress
-- SET DEFAULT 'pushkar';   // single quotes for string


-- ALTER TABLE students
-- DROP CONSTRAINTS "id";


-- ALTER TABLE students 
-- ADD PRIMARY KEY(id)
 

--  //SELECT:- 

-- SELECT * FROM students;


-- SELECT first_name,email FROM customer;


-- SELECT first_name AS name FROM customer;

-- SELECT first_name || ' ' || last_name AS full_name FROM customer;  
-- SELECT NOW();

-- SELECT first_name, last_name 
-- FROM customer 
-- ORDER BY 
-- first_name ASC,
-- last_name DESC;

-- NULLS FIRST NULLS LAST

-- DISTINCT (on 1 column and combination of column)


-- DISTINCT ON:-
-- CREATE TABLE student_scores (
--   id SERIAL PRIMARY KEY,
--   name VARCHAR(50) NOT NULL,
--   subject VARCHAR(50) NOT NULL,
--   score INTEGER NOT NULL
-- );
-- INSERT INTO student_scores (name, subject, score)
-- VALUES
--   ('Alice', 'Math', 90),
--   ('Bob', 'Math', 85),
--   ('Alice', 'Physics', 92),
--   ('Bob', 'Physics', 88),
--   ('Charlie', 'Math', 95),
--   ('Charlie', 'Physics', 90);

-- SELECT 
-- DISTINCT * FROM student_scores ORDER BY name;  

-- SELECT 
-- DISTINCT ON (name)
-- name,score FROM student_scores 
-- ORDER BY name,score DESC;


-- WHERE, AND, OR, LIMIT, FETCH, OFFSET, IN, NOT IN, BETWEEN, NOT BETWEEN, LIKE, IS NULL, IS NOT NULL




-- Basic practice:- 
-- CREATE TABLE orders (
--     order_id INT,
--     customer_id INT,
--     city TEXT,
--     product TEXT,
--     amount NUMERIC,
--     order_date DATE
-- );

-- INSERT INTO orders VALUES
-- (1, 101, 'Mumbai', 'Laptop', 75000, '2026-01-10'),
-- (2, 101, 'Mumbai', 'Mouse', 1200, '2026-01-15'),
-- (3, 102, 'Delhi', 'Laptop', 75000, '2026-01-12'),
-- (4, 102, 'Delhi', 'Keyboard', 3500, '2026-01-20'),
-- (5, 103, 'Mumbai', 'Monitor', 18000, '2026-01-18'),
-- (6, 101, 'Pune', 'Monitor', 18000, '2026-01-25'),
-- (7, 103, 'Mumbai', 'Laptop', 75000, '2026-01-22');

-- List every unique (city, product) pair where at least one order has been placed.

-- SELECT DISTINCT city, product FROM orders;

--Find the most recent order (order_id, customer_id, product, order_date) for each customer.

-- SELECT DISTINCT ON (customer_id) order_id, customer_id, product, order_date 
-- FROM orders
-- ORDER BY customer_id, order_date DESC;

-- Get all unique combinations of product and amount across the entire table.

-- SELECT DISTINCT product, amount FROM orders;

--Retrieve the full order row (order_id, city, customer_id, product, amount) 
--for the highest-value order placed in each city.

-- SELECT DISTINCT ON (city) order_id, city, customer_id, product, amount
-- FROM orders 
-- ORDER BY city, amount DESC;

--Show each customer's earliest purchase (customer_id, product, order_date), breaking ties by the lowest order_id.

-- SELECT DISTINCT ON (customer_id) order_id, customer_id, product, order_date 
-- FROM orders
-- ORDER BY customer_id, order_date ASC,order_date ASC;  -- what if more than one order placed on same day, thats why.

