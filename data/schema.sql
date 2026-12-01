-- Sample schema and data for sql-interview-questions.
-- Works in SQLite 3.25+, PostgreSQL and (with minor changes) MySQL 8.
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS logins;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  id   INTEGER PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE employees (
  id         INTEGER PRIMARY KEY,
  name       TEXT NOT NULL,
  dept_id    INTEGER REFERENCES departments(id),
  manager_id INTEGER REFERENCES employees(id),
  salary     INTEGER NOT NULL,
  hire_date  DATE NOT NULL
);

CREATE TABLE customers (
  id          INTEGER PRIMARY KEY,
  name        TEXT NOT NULL,
  city        TEXT NOT NULL,
  signup_date DATE NOT NULL
);

CREATE TABLE products (
  id       INTEGER PRIMARY KEY,
  name     TEXT NOT NULL,
  category TEXT NOT NULL,
  price    INTEGER NOT NULL
);

CREATE TABLE orders (
  id          INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(id),
  order_date  DATE NOT NULL,
  status      TEXT NOT NULL CHECK (status IN ('pending', 'shipped', 'cancelled'))
);

CREATE TABLE order_items (
  order_id   INTEGER NOT NULL REFERENCES orders(id),
  product_id INTEGER NOT NULL REFERENCES products(id),
  quantity   INTEGER NOT NULL,
  unit_price INTEGER NOT NULL,
  PRIMARY KEY (order_id, product_id)
);

CREATE TABLE logins (
  user_id    INTEGER NOT NULL,
  login_date DATE NOT NULL
);

INSERT INTO departments VALUES
  (1, 'Engineering'), (2, 'Sales'), (3, 'Marketing'), (4, 'HR');

INSERT INTO employees VALUES
  (1,  'Ava',  1,    NULL, 200000, '2018-01-10'),
  (2,  'Ben',  1,    1,    150000, '2019-03-15'),
  (3,  'Cara', 1,    1,    150000, '2020-07-01'),
  (4,  'Dan',  1,    2,    120000, '2021-05-20'),
  (5,  'Eve',  2,    1,    110000, '2019-11-11'),
  (6,  'Finn', 2,    5,     90000, '2022-02-01'),
  (7,  'Gia',  2,    5,    115000, '2023-08-15'),
  (8,  'Hal',  3,    1,     85000, '2020-01-06'),
  (9,  'Ivy',  3,    8,     70000, '2024-04-01'),
  (10, 'Jo',   NULL, NULL,  60000, '2025-01-15');

INSERT INTO customers VALUES
  (1, 'Acme', 'New York',      '2024-01-05'),
  (2, 'Bolt', 'San Francisco', '2024-02-10'),
  (3, 'Cove', 'New York',      '2024-03-12'),
  (4, 'Dune', 'Los Angeles',   '2024-06-01'),
  (5, 'Echo', 'San Francisco', '2025-01-20');

INSERT INTO products VALUES
  (1, 'Laptop', 'Electronics', 1200),
  (2, 'Mouse',  'Electronics',   25),
  (3, 'Desk',   'Furniture',    300),
  (4, 'Chair',  'Furniture',    150),
  (5, 'Lamp',   'Furniture',     40);

INSERT INTO orders VALUES
  (1, 1, '2025-01-03', 'shipped'),
  (2, 1, '2025-01-20', 'shipped'),
  (3, 2, '2025-01-22', 'cancelled'),
  (4, 2, '2025-02-05', 'shipped'),
  (5, 3, '2025-02-14', 'shipped'),
  (6, 1, '2025-03-01', 'shipped'),
  (7, 4, '2025-03-03', 'pending'),
  (8, 3, '2025-03-18', 'shipped');

INSERT INTO order_items VALUES
  (1, 1, 1, 1200), (1, 2, 2, 25),
  (2, 3, 1, 300),
  (3, 1, 1, 1200),
  (4, 4, 4, 150), (4, 5, 1, 40),
  (5, 2, 1, 25), (5, 3, 2, 300),
  (6, 1, 2, 1200),
  (7, 5, 3, 40),
  (8, 4, 2, 150), (8, 2, 1, 25);

INSERT INTO logins VALUES
  (1, '2025-03-01'), (1, '2025-03-02'), (1, '2025-03-02'), (1, '2025-03-03'), (1, '2025-03-05'),
  (2, '2025-03-01'), (2, '2025-03-03'),
  (3, '2025-03-02'), (3, '2025-03-03'), (3, '2025-03-04'), (3, '2025-03-05'), (3, '2025-03-06');
