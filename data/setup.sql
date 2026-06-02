-- ============================================
-- E-COMMERCE DATABASE - Portfolio Project
-- ============================================

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id  INT PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    name        VARCHAR(100) NOT NULL,
    price       DECIMAL(10,2) NOT NULL,
    stock       INT DEFAULT 0
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) UNIQUE NOT NULL,
    country     VARCHAR(50),
    created_at  DATE DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id     INT PRIMARY KEY,
    customer_id  INT REFERENCES customers(customer_id),
    order_date   DATE NOT NULL,
    status       VARCHAR(20) CHECK (status IN ('pending','shipped','delivered','cancelled')),
    total_amount DECIMAL(10,2)
);

CREATE TABLE order_items (
    item_id    INT PRIMARY KEY,
    order_id   INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity   INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id   INT REFERENCES orders(order_id),
    method     VARCHAR(20) CHECK (method IN ('credit_card','paypal','bank_transfer')),
    status     VARCHAR(20) CHECK (status IN ('pending','completed','failed')),
    paid_at    DATE
);

INSERT INTO categories VALUES
(1, 'Electronics'), (2, 'Clothing'), (3, 'Books'), (4, 'Home & Garden');

INSERT INTO products VALUES
(1, 1, 'Laptop Pro 15',      1200.00, 30),
(2, 1, 'Wireless Mouse',       25.00, 150),
(3, 1, 'USB-C Hub',            45.00, 80),
(4, 2, 'Running Shoes',        90.00, 60),
(5, 2, 'Winter Jacket',       130.00, 40),
(6, 3, 'SQL for Everyone',     35.00, 200),
(7, 3, 'Data Science 101',     42.00, 180),
(8, 4, 'Garden Hose 20m',      28.00, 90),
(9, 4, 'Ceramic Plant Pot',    18.00, 120),
(10,1, 'Mechanical Keyboard',  80.00, 55);

INSERT INTO customers VALUES
(1,  'Maria Garcia',   'maria@email.com',  'Colombia',  '2023-01-15'),
(2,  'John Smith',     'john@email.com',   'USA',       '2023-02-20'),
(3,  'Ana Torres',     'ana@email.com',    'Mexico',    '2023-03-10'),
(4,  'Carlos Ruiz',    'carlos@email.com', 'Colombia',  '2023-04-05'),
(5,  'Emma Wilson',    'emma@email.com',   'UK',        '2023-05-18'),
(6,  'Luis Mendez',    'luis@email.com',   'Argentina', '2023-06-22'),
(7,  'Sofia Lee',      'sofia@email.com',  'Colombia',  '2023-07-30'),
(8,  'David Brown',    'david@email.com',  'USA',       '2023-08-14'),
(9,  'Valentina Cruz', 'vale@email.com',   'Colombia',  '2023-09-01'),
(10, 'James Taylor',   'james@email.com',  'UK',        '2023-10-12');

INSERT INTO orders VALUES
(1,  1, '2024-01-10', 'delivered', 1225.00),
(2,  2, '2024-01-15', 'delivered',   90.00),
(3,  3, '2024-02-01', 'shipped',     77.00),
(4,  4, '2024-02-14', 'delivered',  130.00),
(5,  5, '2024-03-05', 'delivered',  280.00),
(6,  1, '2024-03-20', 'cancelled',   45.00),
(7,  6, '2024-04-08', 'delivered',  175.00),
(8,  7, '2024-04-22', 'shipped',     80.00),
(9,  8, '2024-05-10', 'delivered',   53.00),
(10, 9, '2024-05-28', 'pending',    108.00),
(11, 1, '2024-06-15', 'delivered',   35.00),
(12, 3, '2024-06-30', 'delivered',  120.00);

INSERT INTO order_items VALUES
(1,  1, 1,  1, 1200.00),
(2,  1, 2,  1,   25.00),
(3,  2, 4,  1,   90.00),
(4,  3, 6,  1,   35.00),
(5,  3, 7,  1,   42.00),
(6,  4, 5,  1,  130.00),
(7,  5, 1,  1, 1200.00),
(8,  5, 10, 1,   80.00),
(9,  6, 3,  1,   45.00),
(10, 7, 4,  1,   90.00),
(11, 7, 5,  1,  130.00),
(12, 8, 10, 1,   80.00),
(13, 9, 2,  1,   25.00),
(14, 9, 8,  1,   28.00),
(15,10, 4,  1,   90.00),
(16,10, 8,  1,   28.00),
(17,11, 6,  1,   35.00),
(18,12, 9,  2,   18.00),
(19,12, 2,  3,   25.00),
(20,12, 3,  1,   45.00);

INSERT INTO payments VALUES
(1,  1,  'credit_card',   'completed', '2024-01-10'),
(2,  2,  'paypal',        'completed', '2024-01-15'),
(3,  3,  'bank_transfer', 'completed', '2024-02-02'),
(4,  4,  'credit_card',   'completed', '2024-02-14'),
(5,  5,  'credit_card',   'completed', '2024-03-05'),
(6,  6,  'paypal',        'failed',    NULL),
(7,  7,  'bank_transfer', 'completed', '2024-04-09'),
(8,  8,  'credit_card',   'completed', '2024-04-22'),
(9,  9,  'paypal',        'completed', '2024-05-10'),
(10, 10, 'credit_card',   'pending',   NULL),
(11, 11, 'paypal',        'completed', '2024-06-15'),
(12, 12, 'credit_card',   'completed', '2024-07-01');