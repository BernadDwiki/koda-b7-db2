CREATE TABLE events (
    event_id SERIAL PRIMARY KEY,
    event_name VARCHAR(50),
    start_date DATE
);

INSERT INTO events (event_name, start_date)
VALUES ('Event A', '2024-01-01'), ('Event B', '2024-01-05'), ('Event C', '2024-01-10');

TABLE events;

-- tampilkan pasangan event_name dengan next_event nya
SELECT e1.event_name, COALESCE(e2.event_name, 'no next event') AS next_event
FROM events e1
LEFT JOIN events e2 ON e1.start_date < e2.start_date

-- gabungkan next event berdasar event_name
SELECT e1.event_name, COALESCE(string_agg(e2.event_name, ', '), 'no next event') AS next_event
FROM events e1
LEFT JOIN events e2 ON e1.start_date < e2.start_date
GROUP BY e1.event_name;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    referred_by INT 
)

INSERT INTO customers (name, referred_by)
VALUES ('Alice', NULL),('Bob', 1), ('Charlie', 1), ('David', 2), ('Eva', 2), ('Frank', 3);

TABLE customers;


-- 1
SELECT c2.name AS customer_name, c1.name AS referrer_name
FROM customers c1
RIGHT JOIN customers c2 ON c2.referred_by = c1.id 

SELECT c1.name AS customer_name, c2.name AS referrer_name
FROM customers c1
LEFT JOIN customers c2 ON c1.referred_by = c2.id 

-- 2
SELECT c2.name AS customer_name, c1.name AS referrer_name
FROM customers c1
RIGHT JOIN customers c2 ON c2.referred_by = c1.id
WHERE c1.name IS NULL;

SELECT c1.name AS customer_name, c2.name AS referrer_name
FROM customers c1
LEFT JOIN customers c2 ON c1.referred_by = c2.id 
WHERE c2.name IS NULL;

-- 3
SELECT c1.name AS customer_name, COUNT(c2.name)
FROM customers c1
LEFT JOIN customers c2 ON c2.referred_by = c1.id 
GROUP BY c1.name
ORDER BY c1.name

SELECT c2.name AS customer_name, COUNT(c1.name)
FROM customers c1
RIGHT JOIN customers c2 ON c1.referred_by = c2.id 
GROUP BY c2.name
ORDER BY c2.name

-- 4
SELECT c1.name AS customer_name, COUNT(c2.name)
FROM customers c1
LEFT JOIN customers c2 ON c1.id  = c2.referred_by
GROUP BY c1.name
HAVING COUNT(c2.name) > 0

SELECT c2.name AS customer_name, COUNT(c1.name)
FROM customers c1
RIGHT JOIN customers c2 ON c1.referred_by = c2.id 
GROUP BY c2.name
HAVING COUNT(c1.name) > 0