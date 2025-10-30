-- Clean up and create a new database
DROP SCHEMA IF EXISTS BookAFlight;
CREATE SCHEMA IF NOT EXISTS BookAFlight;
USE BookAFlight;

-- Employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    work_location VARCHAR(100) NOT NULL,
    employment_start_date DATE NOT NULL
) ENGINE=InnoDB;

-- Insert employees data
INSERT INTO employees (employee_id, name, job_title, work_location, employment_start_date) VALUES
(1, 'Nora',  'Receptionist', 'Jeddah Airport', '2018-02-08'),
(2, 'Sara',  'Counter Staff','Jeddah Airport', '2020-11-23'),
(3, 'Ahmad', 'Supervisor',   'Riyadh Airport', '2015-09-03'),
(4, 'Omar',  'Boss',         'Riyadh Airport', '2010-12-09'),
(5, 'Hoda',  'Receptionist', 'Riyadh Airport', '2016-06-05');

-- Update and delete records
UPDATE employees
SET employment_start_date = '2016-09-04'
WHERE employee_id = 3;

DELETE FROM employees
WHERE employee_id = 5;

-- Flights table
CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    departure_city VARCHAR(100) NOT NULL,
    arrival_city   VARCHAR(100) NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time   DATETIME NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    employee_id INT,
    CONSTRAINT fk_flights_employee
        FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Insert flights data
INSERT INTO flights (flight_id, departure_city, arrival_city, departure_time, arrival_time, price, employee_id) VALUES
(1, 'Riyadh',  'Jeddah', '2025-01-15 08:00:00', '2025-01-15 10:00:00',  500.00, 1),
(2, 'Jeddah',  'Dubai',  '2025-01-16 14:00:00', '2025-01-16 16:30:00', 1200.00, 2),
(3, 'Riyadh',  'Cairo',  '2025-01-17 18:00:00', '2025-01-17 20:45:00',  900.00, 3),
(4, 'Dammam',  'Riyadh', '2025-01-18 06:00:00', '2025-01-18 07:15:00',  300.00, 4),
(5, 'Jeddah',  'Riyadh', '2025-01-19 20:00:00', '2025-01-19 22:00:00',  400.00, 4);

-- Modify and delete flights
UPDATE flights
SET departure_city = 'Riyadh', arrival_city = 'Dubai', price = 1200.00
WHERE flight_id = 2;

DELETE FROM flights
WHERE flight_id = 5;

-- Simple analysis queries
SELECT arrival_city, COUNT(*) AS number_of_visits
FROM flights
GROUP BY arrival_city;

SELECT departure_city
FROM flights
GROUP BY departure_city
HAVING COUNT(*) > 1;

-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    passport_number VARCHAR(20) NOT NULL UNIQUE,
    nationality VARCHAR(50) NOT NULL,
    special_needs_or_preferences TEXT
) ENGINE=InnoDB;

-- Insert customers data
INSERT INTO customers (customer_id, name, passport_number, nationality, special_needs_or_preferences) VALUES
(101,'Ali Ahmed',   'A1234', 'Saudi',    'Window seat, Vegetarian meal'),
(102,'Sara Khan',   'B5678', 'Pakistani','Assistance with wheelchair'),
(103,'John William','C9012', 'American', 'No special preferences'),
(104,'Amal Hassan', 'D3456', 'Emirati',  'Halal meal'),
(105,'Fatima Ali',  'E7890', 'Egyptian', 'Aisle seat, No peanuts');

-- Edit and clean up data
UPDATE customers
SET nationality = 'Emirati'
WHERE customer_id = 105;

DELETE FROM customers
WHERE customer_id = 103;

-- Customer statistics
SELECT nationality, COUNT(*) AS number_of_customers
FROM customers
GROUP BY nationality;

SELECT nationality, COUNT(*) AS number_of_customers
FROM customers
GROUP BY nationality
HAVING COUNT(*) > 1;

SELECT *
FROM customers
WHERE special_needs_or_preferences IS NOT NULL;

-- Airlines table
CREATE TABLE airlines (
    airline_id INT PRIMARY KEY,
    airline_name VARCHAR(100),
    headquarters VARCHAR(100),
    number_of_planes INT,
    flight_id INT,
    CONSTRAINT fk_airlines_flight
        FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Insert airlines data
INSERT INTO airlines (airline_id, airline_name, headquarters, number_of_planes, flight_id) VALUES
(101, 'American Airlines', 'Texas',   915, 1),
(102, 'Turkish Airlines',  'Istanbul',415, 2),
(103, 'Emirates',          'Dubai',   262, 3),
(104, 'Qatar Airways',     'Doha',    234, 4),
(105, 'Saudia',            'Jeddah',  144, 2);

-- Update and delete records
UPDATE airlines
SET number_of_planes = 124
WHERE airline_id = 101;

DELETE FROM airlines
WHERE airline_id = 105;

-- Display results
SELECT * FROM airlines ORDER BY airline_id ASC;

SELECT airline_id, airline_name, number_of_planes
FROM airlines
WHERE number_of_planes > 30
ORDER BY number_of_planes DESC;

-- Bookings table
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    flight_i_
