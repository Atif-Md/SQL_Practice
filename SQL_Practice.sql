create table employee(
	employee_id serial primary key,
	name varchar(100) not null,
	postiion varchar(50),
	department varchar(50),
	hire_date date,
	salary numeric(10, 2)
);

select * from employee;

insert into employee(name, postiion, department, hire_date, salary)
		values ('Atiff', 'Java Developer', 'IT', '2023-11-15', 25000.00),
			('Zaki', 'Frontend Developer', 'IT', '2025-10-11', 26000.00),
			('Anas', 'Accountant', 'Finance', '2024-05-02', 22000.00),
			('Abuzar', 'La', 'IT', '2023-11-15', 25000.00),
			('Atiff', 'Junior Developer', 'IT', '2023-11-15', 25000.00);


create table employee2(
	employee_id int primary key,
	name varchar(50) not null,
	position varchar(50),
	dep
)

create table users(
	user_id int primary key,
	name varchar(50) not null,
	email varchar(50) unique,
	age integer check (age >= 18),
	reg_date timestamp default current_timestamp
);

insert into users(user_id, name, email, age)
	values(2, 'Arish', 'arish@gmail.com', 18);

UPDATE users
SET age=22
WHERE user_id=4;

UPDATE USERS
SET
	AGE = AGE + 1
WHERE
	EMAIL LIKE '%@gmail.com.com';


SELECT
	*
FROM
	USERS
ORDER BY
	USER_ID;


ALTER TABLE users
RENAME COLUMN username TO Full_Name;


ALTER TABLE users
ALTER COLUMN age TYPE  SMALLINT;

ALTER TABLE users
ALTER COLUMN city SET NOT NULL;

-- Adding check constraint to age column
ALTER TABLE users
ADD CONSTRAINT age CHECK(age>=15);



DROP TABLE IF EXISTS employee2;

CREATE TABLE employees(
	employee_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	department VARCHAR(50),
	salary DECIMAL(10, 2) CHECK(salary > 0), 
	joining_date DATE NOT NULL,
	age INT CHECK(age>=18)
);


INSERT INTO employees(first_name, last_name, department, salary, joining_date, age) VALUES
				('MD', 'Atiff', 'IT', 60000.00, '2023-09-12', 26),
				('Surnapaka', 'Prathiba', 'Operations', 70000.00, '2022-05-22', 26),
				('Baaji', 'Baaji', 'HR', 55000.00, '2025-03-02', 24),
				('Mounik')




CREATE TABLE employee2_temp(
	employee_id	INT	PRIMARY KEY,
	first_name	VARCHAR(50)	NOT NULL,
	last_name	VARCHAR(50),	
	email	VARCHAR(50),	
	department	VARCHAR(50),	
	salary	DECIMAL(10, 2),	
	joining_date VARCHAR(20),	
	age	INT	
);

COPY
employee2_temp(employee_id, first_name, last_name, email, department, salary, joining_date, age)
FROM 'D:\PostgreSQL\ST - SQL ALL PRACTICE FILES SD61\ST - SQL ALL PRACTICE FILES-2\All Excel Practice Files\employee_data.csv'
DELIMITER ','
CSV HEADER;

CREATE TABLE employee2(
	employee_id	INT	PRIMARY KEY,
	first_name	VARCHAR(20)	NOT NULL,
	last_name	VARCHAR(20),	
	email	VARCHAR(20),	
	department	VARCHAR(20),	
	salary	DECIMAL(10, 2),	
	joining_date DATE,	
	age	INT	
);

ALTER TABLE employee2
ALTER COLUMN email TYPE VARCHAR(100);


SELECT * FROM employee2;

INSERT INTO 
employee2(employee_id, first_name, last_name, email, department, salary, joining_date, age)
SELECT 
	employee_id::INT,
	first_name,
	last_name,
	email,
	department,
	salary,
	TO_DATE(joining_date, 'DD-MM-YY'),
	age
FROM employee2_temp;


CREATE TABLE employee3_temp(
	employee_id	INT	PRIMARY KEY,
	first_name	VARCHAR(20)	NOT NULL,
	last_name	VARCHAR(20) NOT NULL,	
	email	VARCHAR(50),	
	department	VARCHAR(20),
	salary	NUMERIC(10, 2),	
	joining_date VARCHAR(20),	
	age	INT
);

SELECT * FROM employee3_temp;




CREATE TABLE employee3(
	employee_id	INT	PRIMARY KEY,
	first_name	VARCHAR(20)	NOT NULL,
	last_name	VARCHAR(20) NOT NULL,	
	email	VARCHAR(50),	
	department	VARCHAR(20),
	salary	NUMERIC(10, 2),	
	joining_date DATE,	
	age	INT	
);

INSERT INTO
employee3(employee_id, first_name, last_name, email, department, salary, joining_date, age)
SELECT
	employee_id::INT,
	first_name,
	last_name,
	email,
	department,
	salary,
	TO_DATE(joining_date, 'YY-MM-DD'),
	age
FROM employ

SELECT * FROM employee2;

--Find employees where email column is NULL (if applicable)
SELECT * FROM employee2
WHERE email IS NULL;

--List employees sorted by salary in descending order
SELECT first_name, salary
FROM employee2
ORDER BY salary DESC;

--Top 5 highest paid employee
SELECT first_name, salary
FROM employee2
ORDER BY salary DESC
LIMIT 5;

--Retrieve a list of unique departments
SELECT DISTINCT department
FROM employee2;


SELECT * FROM students_2023;

SELECT * FROM students_2024;

-- Combine results, removes duplicates - UNION
SELECT * FROM students_2023
UNION
SELECT * FROM students_2024;


-- Combine results, keeps duplicates - UNION ALL
SELECT * FROM students_2023
UNION ALL
SELECT * FROM students_2024;


--Return common results in both
SELECT * FROM students_2023
INTERSECT
SELECT * FROM students_2024;

--=============================Functions=======================
--Aggregate functions: COUNT(), SUM(), AVG(), MAX(), MIN()
DROP TABLE IF EXISTS products;

CREATE TABLE products(
	product_id SERIAL PRIMARY KEY,
	product_name VARCHAR(50),
	category VARCHAR(50),
	price NUMERIC(10, 2),
	quantity INT,
	added_date DATE,
	discount_rate NUMERIC(5, 2)
);

INSERT INTO products(product_name, category, price, quantity, added_date, discount_rate) VALUES
		('Laptop', 'Electronics', 75000.50, 10, '2025-01-15', 10.00),
		('Smartphone', 'Electronics', 45000.99, 25, '2024-02-20', 5.00),
		('Headphones', 'Accessories', 1500.75, 50, '2024-03-05', 15.00),
		('Office Chair', 'Furniture', 5500.00, 20, '2023-12-01', 20.00),
		('Desk', 'Furniture', 8000.00, 15, '2023-11-20', 12.00),
		('Monitor', 'Electronics', 12000.00, 8, '2024-01-10', 8.00),
		('Printer', 'Electronics', 9500.50, 5, '2024-02-01', 7.5),
		('Mouse', 'Accessories', 750.00, 40, '2024-03-18', 10.00),
		('Keyboard', 'Accessories', 1250.00, 35, '2024-03-18', 10.00),
		('Tablet', 'Electronics', 30000.00, 12, '2024-02-28', 5.00);

SELECT * FROM products;

--Total quantity available of all products
SELECT SUM(quantity) AS total_quantity
FROM products;

--Quantity of electronics which price is more than 20000
SELECT SUM(quantity) AS QTY_of_elec
FROM products
WHERE category='Electronics' AND price>20000;


--Total number of products
SELECT COUNT(product_name) AS no_of_prod
FROM products;

SELECT COUNT(*) AS no_of_prod
FROM products;


--COUNT the number of products which contain 'phone' in their name
SELECT COUNT(*) AS prod_with_condi
FROM products
WHERE product_name LIKE '%phone';



--Average price of products
SELECT AVG(price) AS avg_price
FROM products


--Average price with condition
SELECT AVG(price) AS avg_price
FROM products
WHERE category='Accessories' OR added_date > '2024-02-01';

SELECT * FROM products ORDER BY product_id;

UPDATE products
SET added_date='2024-01-15'
WHERE product_name='Laptop';


--Maximum and Minimum price
SELECT MAX(price) AS max_price,
		MIN(price) AS min_price
FROM products;


-- Get all categories in upper case
SELECT UPPER(category) AS Categories_Capital
FROM products;


--Get all categories in lower case
SELECT LOWER(category) AS categories_lower
FROM products;


--Join product_name and category name with hyphen
SELECT CONCAT(product_name, '-', category) AS product_details
FROM products;


--Extract the first 5 characters from product name
SELECT SUBSTRING(product_name, 2, 5) AS short_name
FROM products;


--COUNT Length
SELECT product_name, LENGTH(product_name) AS count_of_char
FROM products;


--Remove the leading and trailing spaces
SELECT TRIM('  Monitor   ') AS trimmed_text;



--Replace the word 'phone' with 'device'
SELECT REPLACE(product_name, 'phone', 'device') AS updated
FROM products;


--Get the first 3 characters from category
SELECT LEFT(category, 3) AS first_3_char
FROM products;


--Get the last 3 characters from category
SELECT RIGHT(category, 3) AS last_3_char
FROM products;


--NOW() :- Get current date and time
SELECT NOW() AS current_dateNtime;


--CURRENT_DATE :- Get current date
SELECT CURRENT_DATE AS today_date;

SELECT added_date, CURRENT_DATE, (CURRENT_DATE - added_date) AS days_difference
FROM products;


--EXTRACT() :- Extract parts of a date
--Extract the year, month and day from the added_date column
SELECT product_name,
		EXTRACT(YEAR FROM added_date) AS year_added,
		EXTRACT(MONTH FROM added_date) AS month_added,
		EXTRACT(DAY FROM added_date) AS day_added
FROM products;


--AGE() :- Calculate age between dates
--Calculate the time difference between added_date and today's date
SELECT product_name,
		AGE(CURRENT_DATE, added_date) AS time_since_added
FROM products;


--TO_CHAR() :- Format dates and Strings
--Format added_date in a custom format(DD-MM-YYYY)
SELECT product_name,
		TO_CHAR(added_date, 'DD-MM-YYYY') AS formatted_date,
--		TO_CHAR(added_date, 'DD-Mon-YYYY') AS formatted1_date,
--		TO_CHAR(added_date, 'DD-MM-YY') AS formatted2_date,
--		TO_CHAR(added_date, 'DD-Mon-YY') AS formatted3_date,
--		TO_CHAR(added_date, 'DD-Month-YYYY') AS formatted4_date,
--		TO_CHAR(added_date, 'DD-Month-YY') AS formatted5_date,
		TO_CHAR(added_date, 'MM-DD-YYYY') AS formatted6_date
FROM products;


--DATE_PART() :- Get specific date part
--Extract the day of the week
SELECT product_name, added_date,
		DATE_PART('dow', added_date) day_of_week,
		DATE_PART('year', added_date) year_added,
		DATE_PART('month', added_date) month_added,
		DATE_PART('day', added_date) day_added
FROM products;


--DATE_TRUNC() :- Truncate date to precision
--Truncate added date to the start of the month
SELECT product_name, added_date,
		DATE_TRUNC('month', added_date) AS month_start,
		DATE_TRUNC('week', added_date) AS week_start,
		DATE_PART('isodow', added_date) AS day_of_week
FROM products;


--INTERVAL :- Add or subtract time intervals
--Add 6 months to added date
SELECT product_name, added_date,
		added_date + INTERVAL '6 days' AS new_date,
		added_date + INTERVAL '6 months' AS new_date1
FROM products;


--CURRENT_TIME() :- Get current time
--Retrieve only the current time
SELECT CURRENT_TIME AS current_time1;


--TO_DATE() :- Convert string to date 
--Convert a string to date format
SELECT TO_DATE('28-11-2024', 'DD-MM-YYYY') AS converted_date;


/* CASE Function :- Categorizing based on conditions
	We will categorize products into price ranges

	Expensive if the price is >= 50000
	Moderate if the price is between 10000 and 49999
	Affordable if the price is less than 10000
*/
SELECT product_name, price,
		CASE
			WHEN price >= 50000 THEN 'Expensive'
			WHEN price BETWEEN 10000 AND 49999 THEN 'Moderate'
			ELSE 'Affordable'
		END AS price_category
FROM products;




