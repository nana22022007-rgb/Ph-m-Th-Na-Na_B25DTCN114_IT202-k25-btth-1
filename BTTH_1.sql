DROP DATABASE IF EXISTS mini_mart;
CREATE DATABASE mini_mart;
USE mini_mart;

-- Customers
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') 
);

-- Products
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT ,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) ,
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

-- Orders
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE DEFAULT (CURRENT_DATE),
    status ENUM('completed', 'cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Order Details
CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2) ,
    FOREIGN KEY (order_id) REFERENCES orders(id) ,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'HCM', 'Normal'),
('Le Van C', '0903333333', 'Da Nang', 'VIP'),
('Pham Thi D', '0904444444', 'Hue', 'Normal'),
('Hoang Van E', '0905555555', 'Hai Phong', 'Normal'),
('Vo Thi F', '0906666666', 'Can Tho', 'Normal'), -- chưa mua
('Do Van G', '0907777777', 'Nghe An', 'Normal'); -- chưa mua

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi', 'Food', 20000, 50),
('Banh mi', 'Food', 10000, 100),
('Nuoc ngot', 'Drink', 15000, 80),
('Tra sua', 'Drink', 30000, 40),
('Mi goi', 'Food', 5000, 200),
('Dau goi', 'Personal Care', 70000, 30),
('Sua tam', 'Personal Care', 90000, 20),
('Kem danh rang', 'Personal Care', 25000, 0), -- stock = 0
('Cafe', 'Drink', 40000, 60),
('Banh quy', 'Food', 35000, 25);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 40000),
(1, 2, 3, 30000),

(2, 3, 1, 15000),
(2, 4, 2, 60000),
(2, 5, 5, 25000),

(3, 1, 1, 20000),
(3, 6, 1, 70000),

(4, 7, 2, 180000),
(4, 8, 1, 25000),

(5, 9, 1, 40000),
(5, 10, 2, 70000),
(5, 2, 1, 10000);

UPDATE products
SET stock = stock - 5
WHERE id = 1 AND stock >= 5;