-- ==========================================
-- SELECT
-- ==========================================

-- Q1: Get the first name and email of all customers.
SELECT first_name, email
FROM customer;


-- Q2: Get the title, description and release year
-- of all films.
SELECT title, description, release_year
FROM film;

-- Q3: Get the customer_id, amount, and payment_date
-- from all payments.
SELECT customer_id, amount, payment_date FROM payment;

-- ==========================================
-- ORDER BY
-- ==========================================

-- Q1: Get film title and length.
-- Sort from shortest to longest.
SELECT title, length
FROM film
ORDER BY length;


-- Q2: Get customer_id and amount.
-- Sort payments from highest to lowest.
SELECT customer_id, amount
FROM payment
ORDER BY amount DESC;

-- Q3: Get first_name and last_name.
-- Sort by first_name in ascending order.
-- If two customers have the same first_name,
-- sort their last_name in descending order.
SELECT first_name, last_name FROM customer 
ORDER BY first_name, last_name DESC;



-- ==========================================
-- DISTINCT
-- ==========================================

-- Q1: Find all unique store_id values
-- from the customer table.
SELECT DISTINCT store_id FROM customer;

-- Q2: Find all unique combinations of rating
-- and rental_duration from the film table.
SELECT DISTINCT rating, rental_duration FROM film;

-- Q3: Find all unique combinations of customer_id
-- and staff_id from the payment table.
SELECT DISTINCT customer_id, staff_id FROM payment;


-- ==========================================
-- DISTINCT ON
-- ==========================================
-- Q1: Get one payment for each customer.
-- Keep the latest payment for each customer.
-- Return customer_id, amount, and payment_date.

SELECT DISTINCT ON (customer_id) customer_id, amount, payment_date 
FROM payment
ORDER BY customer_id, payment_date DESC;

-- Q2: Get one film for each rating.
-- Keep the longest film for each rating.
-- Return rating, title, and length.

SELECT DISTINCT ON (rating) rating, title, length
FROM film
ORDER BY rating, length DESC;


-- Q3: Get one customer for each store.
-- Keep the customer whose last name comes first alphabetically.
-- Return store_id, first_name, and last_name.
SELECT DISTINCT ON (store_id) store_id, first_name, last_name
FROM customer
ORDER BY store_id , last_name;

-- ==========================================
-- WHERE
-- ==========================================

-- Q1: Get first_name, last_name, and email
-- for customers whose first_name is 'Jamie'.

SELECT first_name, last_name,email 
FROM customer
WHERE first_name='Jamie';

-- Q2: Get title, length, and rating
-- for films whose length is greater than 120.

SELECT title, length, rating 
FROM film
WHERE length>120;

-- Q3: Get customer_id, amount, and payment_date
-- for payments where amount is greater than 5.
SELECT customer_id,amount, payment_date
FROM payment
WHERE amount > 5;

-- ==========================================
-- LIMIT & OFFSET
-- ==========================================
-- Q1: Using the film table:
-- Skip 10 then find the 5 shortest films.
-- return title length.

SELECT title ,length 
FROM film
ORDER BY length ASC 
LIMIT 5
OFFSET 10;

-- Q2: Get page 3 of the payments,
-- assuming 10 payments per page.
-- Return payment_id, customer_id, and amount.
-- Sort by payment_id in ascending order.

SELECT payment_id, customer_id, amount
FROM payment
ORDER BY payment_id
LIMIT 10
OFFSET 20

-- ==========================================
-- IN
-- ==========================================

-- Q1: Using the film table:
-- Find films whose rating is either G, PG, or PG-13.
-- return title, rating.
SELECT title , rating 
FROM film
WHERE rating IN('G','PG','PG-13');

-- Q2: Using the customer table:
-- Find customers whose customer_id is either 5, 10, 15, or 20.
-- return customer_id, first_name, last_name.
SELECT customer_id , first_name, last_name
FROM customer
WHERE customer_id IN(5,10,15,20);

-- ==========================================

-- BETWEEN

-- ==========================================

-- Q1: Using the film table:

-- Find films whose rental_rate is between 1.00 and 3.00
-- and whose length is between 100 and 150 minutes.

SELECT title, rental_rate ,length
FROM film
WHERE length BETWEEN 100 AND 150 
AND rental_rate BETWEEN 1.00 AND 3.00;

-- ==========================================

-- LIKE

-- ==========================================

-- Q1: Using the customer table:

-- Find customers whose first_name ends with the letter 'a'.

-- return first_name, last_name.

SELECT first_name
FROM customer
WHERE first_name LIKE '%a'


-- Q1: Using the film table:

-- Find films whose title contains the word 'LOVE'.

-- return title.


SELECT title
FROM film
WHERE title LIKE '%LOVE%';


-- ==========================================

-- GROUP BY

-- ==========================================

-- Q1: Using the film table:

-- Find how many films there are for each rating.

-- return rating, number_of_films.

SELECT rating, 
COUNT(*)
FROM films
GROUP BY rating;

-- Q2: Using the customer table:

-- Find how many customers belong to each store.

-- return store_id, number_of_customers.

SELECT store_id, 
COUNT(*)
FROM customer
GROUP BY store_id;

-- Q3: Using the film table:

-- Find the average rental_rate for each rating.

-- return rating, average_rental_rate.

SELECT rating, AVG(rental_rate)
FROM film
GROUP BY rating;


-- Q4: Using the payment table:

-- Find the total amount spent by each customer.

-- return customer_id, total_spent.

SELECT customer_id, SUM(amount)
FROM payment
GROUP BY customer_id


-- ==========================================

-- HAVING

-- ==========================================

-- Q1: Using the film table:

-- Find each rating and the number of films for that rating.

-- Only return ratings that have more than 200 films.

-- return rating, number_of_films.

SELECT rating, COUNT(*) 
FROM film
GROUP BY rating
HAVING COUNT(*) > 200


-- Q2: Using the payment table:

-- Find each customer and their total amount spent.

-- Only return customers who have spent more than 150.

-- return customer_id, total_spent.

SELECT customer_id, SUM(amount)
FROM payment
GROUP BY customer_id
HAVING SUM(amount)>150

-- Q3: Using the film table:

-- Find each rating and the average rental rate for that rating.

-- Only return ratings where the average rental rate is greater than 3.

-- return rating, average_rental_rate.

SELECT rating, AVG(rental_rate)
FROM film
GROUP BY rating
HAVING AVG(rental_rate) > 3

-- ==========================================

-- INSERT

-- ==========================================

-- Q1: Using the customer table:

-- Insert a new customer.

-- Set:
-- store_id = 1
-- first_name = 'Mohit'
-- last_name = 'Sharma'
-- email = 'mohit@example.com'

-- Write the INSERT query.

INSERT INTO customer(store_id, first_name, last_name, email)
VALUES (1,'Mohit','Sharma','mohit@example.com')
RETURNING *;

-- ==========================================

-- UPDATE

-- ==========================================

-- Q1: Using the film table:

-- Increase the rental_rate of all films by 1.

-- Update rental_rate accordingly.

UPDATE film
SET rental_rate= rental_rate+1;
RETURNING *


-- Q2: Using the customer table:

-- Change the email of the customer with customer_id = 5

-- to 'newemail@example.com'.

UPDATE customer 
SET email='newemail@gmail.com'
WHERE customer_id=5
RETURNING *


-- ==========================================

-- INNER JOIN

-- ==========================================

-- Q1: Using the customer and payment tables:

-- Find all payments along with the first_name
-- of the customer who made each payment.

-- return customer_id, first_name, amount.

SELECT customer.customer_id, first_name, amount 
FROM customer 
JOIN payment
ON customer.customer_id= payments.customer_id

-- Q2: Using the film and inventory tables:

-- Find all films that are available in inventory.

-- return film_id, title, inventory_id.

SELECT film.film_id, title, inventory.inventory_id
FROM film 
JOIN inventory
ON film.film_id = inventory.film_id

-- Q3: Using the customer and address tables:

-- Find each customer's name and their address.

-- return customer_id, first_name, last_name, address.

SELECT customer.customer_id, first_name, last_name, address.address
FROM customer
JOIN address
ON customer.address_id = address.address_id


-- ==========================================

-- LEFT JOIN

-- ==========================================

-- Q1: Using the customer and payment tables:

-- Find all customers and their payments.

-- Include customers who have made no payments.

-- return customer_id, first_name, amount.

SELECT customer.customer_id,first_name, payment.amount
FROM customer 
LEFT JOIN payment
ON customer.customer_id = payment.customer_id

-- ==========================================

-- FULL OUTER JOIN

-- ==========================================

-- Q1: Using the customer and payment tables:

-- Show all customers and all payments.

-- Include customers without payments
-- and payments without a matching customer.

-- return customer_id, first_name, payment_id, amount.

SELECT customer.customer_id, first_name, payment.payment_id, payment.amount
FROM customer
FULL JOIN payment
ON customer.customer_id = payment.customer_id

-- ==========================================

-- JOIN + GROUP BY

-- ==========================================

-- Q1: Using the customer and payment tables:

-- Find the total amount spent by each customer.

-- return customer_id, first_name, total_spent.

SELECT customer.customer_id, first_name, SUM(payment.amount) AS total_spent
FROM customer
JOIN payment
ON customer.customer_id = payment.customer_id
GROUP BY customer.customer_id, first_name


-- ==========================================

-- JOIN + GROUP BY + HAVING

-- ==========================================

-- Q1: Using the customer and payment tables:

-- Find the total amount spent by each customer.

-- Only return customers who have spent more than 150.

-- return customer_id, first_name, total_spent.


SELECT customer.customer_id , first_name, SUM(payment.amount) AS total_spent
FROM customer
JOIN payment
ON customer.customer_id = payment.customer_id
GROUP BY customer.customer_id, first_name
HAVING SUM(payment.amount) > 150;  -- dont use col. alias in having
