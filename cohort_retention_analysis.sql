CREATE DATABASE cohort_analysis;

USE cohort_analysis;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    signup_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

INSERT INTO customers VALUES
(1, 'Rahul', '2025-01-05'),
(2, 'Priya', '2025-01-10'),
(3, 'Amit', '2025-01-15'),
(4, 'Sneha', '2025-02-05'),
(5, 'Neha', '2025-02-10'),
(6, 'Karan', '2025-02-15'),
(7, 'Riya', '2025-03-05'),
(8, 'Arjun', '2025-03-10'),
(9, 'Pooja', '2025-03-15'),
(10, 'Vikas', '2025-03-20');

INSERT INTO orders VALUES
(101, 1, '2025-01-10'),
(102, 2, '2025-01-15'),
(103, 3, '2025-01-20'),
(104, 1, '2025-02-10'),
(105, 2, '2025-02-15'),
(106, 3, '2025-03-10'),
(107, 4, '2025-02-10'),
(108, 5, '2025-02-15'),
(109, 6, '2025-02-20'),
(110, 4, '2025-03-15'),
(111, 5, '2025-04-10'),
(112, 7, '2025-03-10'),
(113, 8, '2025-03-15'),
(114, 9, '2025-03-20'),
(115, 7, '2025-04-10'),
(116, 1, '2025-04-15'),
(117, 2, '2025-04-20'),
(118, 10, '2025-03-25');

INSERT INTO order_items VALUES
(1, 101, 'Laptop', 1, 50000),
(2, 102, 'Mouse', 2, 500),
(3, 103, 'Keyboard', 1, 1500),
(4, 104, 'Mobile', 1, 20000),
(5, 105, 'Headphones', 1, 2000),
(6, 106, 'Laptop', 1, 50000),
(7, 107, 'Mouse', 1, 500),
(8, 108, 'Mobile', 1, 20000),
(9, 109, 'Keyboard', 2, 1500),
(10, 110, 'Laptop', 1, 50000),
(11, 111, 'Mouse', 2, 500),
(12, 112, 'Mobile', 1, 20000),
(13, 113, 'Headphones', 1, 2000),
(14, 114, 'Keyboard', 1, 1500),
(15, 115, 'Laptop', 1, 50000),
(16, 116, 'Mouse', 1, 500),
(17, 117, 'Mobile', 1, 20000),
(18, 118, 'Headphones', 2, 2000);

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM order_items;

-- Display customer order details--
SELECT
    c.customer_id,
    c.customer_name,
    c.signup_date,
    o.order_id,
    o.order_date
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- join three tables --
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    oi.product_name,
    oi.quantity,
    oi.price
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id;
    
-- calculate total sales by product--

SELECT
    oi.product_name,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.quantity * oi.price) AS total_sales
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY oi.product_name
ORDER BY total_sales DESC;

-- Total spending by customers -- 
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.price) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;

-- calculate monthly active customers--
SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    COUNT(DISTINCT customer_id) AS active_customers
FROM orders
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    order_year,
    order_month;
    
-- customer first purchase--
SELECT
    customer_id,
    MIN(order_date) AS first_purchase_date
FROM orders
GROUP BY customer_id
ORDER BY customer_id;

-- identify customer cohort--
WITH first_purchase AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_purchase_date
    FROM orders
    GROUP BY customer_id
)

SELECT
    customer_id,
    first_purchase_date,
    DATE_FORMAT(
        first_purchase_date, '%Y-%m'
    ) AS cohort_month
FROM first_purchase
ORDER BY customer_id;

-- monthly customer activity --
WITH first_purchase AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_purchase_date
    FROM orders
    GROUP BY customer_id
)

SELECT DISTINCT
    fp.customer_id,
    DATE_FORMAT(
        fp.first_purchase_date, '%Y-%m'
    ) AS cohort_month,
    DATE_FORMAT(
        o.order_date, '%Y-%m'
    ) AS activity_month
FROM first_purchase fp
INNER JOIN orders o
    ON fp.customer_id = o.customer_id
ORDER BY
    cohort_month,
    activity_month;
    
    
-- cohort retention percentage --
WITH first_purchase AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_purchase_date
    FROM orders
    GROUP BY customer_id
),

cohort_activity AS (
    SELECT DISTINCT
        fp.customer_id,

        DATE_FORMAT(
            fp.first_purchase_date, '%Y-%m'
        ) AS cohort_month,

        DATE_FORMAT(
            o.order_date, '%Y-%m'
        ) AS activity_month,

        (
            (YEAR(o.order_date) -
             YEAR(fp.first_purchase_date)) * 12
            +
            (MONTH(o.order_date) -
             MONTH(fp.first_purchase_date))
        ) AS month_number

    FROM first_purchase fp

    INNER JOIN orders o
        ON fp.customer_id = o.customer_id
),

cohort_size AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT customer_id) AS total_customers
    FROM cohort_activity
    GROUP BY cohort_month
),

retention AS (
    SELECT
        cohort_month,
        month_number,
        COUNT(DISTINCT customer_id) AS retained_customers
    FROM cohort_activity
    GROUP BY cohort_month, month_number
)

SELECT
    r.cohort_month,
    r.month_number,
    r.retained_customers,
    cs.total_customers,

    ROUND(
        r.retained_customers * 100.0 /
        cs.total_customers, 2
    ) AS retention_percentage

FROM retention r

INNER JOIN cohort_size cs
    ON r.cohort_month = cs.cohort_month

ORDER BY
    r.cohort_month,
    r.month_number;
    
-- cohort retention matrix -- 
WITH first_purchase AS (
    SELECT customer_id, MIN(order_date) AS first_date
    FROM orders
    GROUP BY customer_id
),

activity AS (
    SELECT DISTINCT
        fp.customer_id,
        DATE_FORMAT(fp.first_date, '%Y-%m') AS cohort,
        (YEAR(o.order_date) - YEAR(fp.first_date)) * 12
        + MONTH(o.order_date) - MONTH(fp.first_date) AS month_no
    FROM first_purchase fp
    JOIN orders o ON fp.customer_id = o.customer_id
),

sizes AS (
    SELECT cohort, COUNT(*) AS cohort_size
    FROM (
        SELECT DISTINCT cohort, customer_id
        FROM activity
    ) x
    GROUP BY cohort
)

SELECT
    a.cohort,

    ROUND(
        COUNT(DISTINCT CASE WHEN month_no = 0
        THEN customer_id END) * 100.0 / s.cohort_size, 2
    ) AS Month_0,

    ROUND(
        COUNT(DISTINCT CASE WHEN month_no = 1
        THEN customer_id END) * 100.0 / s.cohort_size, 2
    ) AS Month_1,

    ROUND(
        COUNT(DISTINCT CASE WHEN month_no = 2
        THEN customer_id END) * 100.0 / s.cohort_size, 2
    ) AS Month_2,

    ROUND(
        COUNT(DISTINCT CASE WHEN month_no = 3
        THEN customer_id END) * 100.0 / s.cohort_size, 2
    ) AS Month_3

FROM activity a
JOIN sizes s ON a.cohort = s.cohort
GROUP BY a.cohort, s.cohort_size
ORDER BY a.cohort;