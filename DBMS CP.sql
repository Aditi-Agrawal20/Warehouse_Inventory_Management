-- ============================================================
-- DATABASE : INVENTORY_MANAGEMENT
-- AUTHOR   : Bansilal Ramnath Agarwal Charitable Trust’s
--             Vishwakarma Institute of Technology, Pune
-- SUBJECT  : Database Management Systems (SE2004)
-- ============================================================

-- Create a new database
CREATE DATABASE IF NOT EXISTS inventory_management;
USE inventory_management;

-- ============================================================
-- 1. PRODUCT TABLE
-- ============================================================
CREATE TABLE product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    unit VARCHAR(50),
    category VARCHAR(50),
    description TEXT
);

-- ============================================================
-- 2. BATCH TABLE
-- ============================================================
CREATE TABLE batch (
    batch_id INT AUTO_INCREMENT PRIMARY KEY,
    quantity INT NOT NULL,
    mfg_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    received_date DATE NOT NULL,
    product_id INT,
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

-- ============================================================
-- 3. SHELF TABLE
-- ============================================================
CREATE TABLE shelf (
    shelf_id INT AUTO_INCREMENT PRIMARY KEY,
    shelf_code VARCHAR(20) UNIQUE,
    location_description VARCHAR(100)
);

-- ============================================================
-- 4. REORDER ALERT TABLE
-- ============================================================
CREATE TABLE reorder_alert (
    alert_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    alert_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    message VARCHAR(255),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

-- ============================================================
-- INSERTING SAMPLE DATA
-- ============================================================

-- 1️⃣ PRODUCT TABLE (20 records)
INSERT INTO product (product_name, unit, category, description)
VALUES
('LED Bulb 10W', 'Pieces', 'Electrical', 'Energy-efficient LED bulb for home lighting'),
('Ceiling Fan 1200mm', 'Pieces', 'Electrical', 'High-speed ceiling fan with 3 blades'),
('Extension Cord 5m', 'Pieces', 'Electrical', '5-meter extension cord with surge protection'),
('Washing Powder 1kg', 'Packets', 'Household', 'High-quality detergent powder for washing clothes'),
('Dishwash Liquid 500ml', 'Bottles', 'Household', 'Lemon-scented dishwashing liquid for utensils'),
('Toothpaste 200g', 'Tubes', 'Personal Care', 'Fluoride toothpaste for healthy teeth'),
('Shampoo 1L', 'Bottles', 'Personal Care', 'Anti-dandruff shampoo for all hair types'),
('Soap Bar 125g', 'Pieces', 'Personal Care', 'Moisturizing bathing soap'),
('Floor Cleaner 1L', 'Bottles', 'Household', 'Pine-scented floor disinfectant'),
('Hand Sanitizer 500ml', 'Bottles', 'Health', 'Alcohol-based instant hand sanitizer'),
('Battery AA Pack', 'Packets', 'Electrical', 'Pack of 4 long-lasting AA batteries'),
('Mobile Charger', 'Pieces', 'Electronics', 'Fast charger for smartphones'),
('Laptop Adapter', 'Pieces', 'Electronics', '65W universal laptop adapter'),
('Mouse Wireless', 'Pieces', 'Electronics', 'Ergonomic wireless mouse'),
('Keyboard USB', 'Pieces', 'Electronics', 'Standard USB keyboard'),
('Printer Ink Cartridge', 'Pieces', 'Office Supplies', 'Black ink cartridge for printer'),
('Notebook A4 200 Pages', 'Pieces', 'Stationery', 'Ruled notebook for writing'),
('Pen Blue Ink', 'Pieces', 'Stationery', 'Smooth-flow blue ink pen'),
('Marker Black', 'Pieces', 'Stationery', 'Permanent black marker for whiteboards'),
('Stapler Medium', 'Pieces', 'Office Supplies', 'Medium-size stapler with pins');

-- 2️⃣ BATCH TABLE (20 records)
INSERT INTO batch (quantity, mfg_date, expiry_date, received_date, product_id)
VALUES
(500, '2025-01-15', '2026-01-15', '2025-02-01', 1),
(300, '2025-02-10', '2027-02-10', '2025-02-25', 2),
(200, '2025-03-05', '2027-03-05', '2025-03-20', 3),
(90,  '2025-04-10', '2026-04-10', '2025-04-20', 4),
(60,  '2025-05-12', '2026-05-12', '2025-05-25', 5),
(250, '2025-06-01', '2027-06-01', '2025-06-10', 6),
(150, '2025-06-15', '2027-06-15', '2025-06-25', 7),
(180, '2025-07-01', '2026-07-01', '2025-07-10', 8),
(120, '2025-07-15', '2026-07-15', '2025-07-25', 9),
(80,  '2025-08-01', '2026-08-01', '2025-08-10', 10),
(500, '2025-08-15', '2028-08-15', '2025-08-25', 11),
(250, '2025-09-01', '2028-09-01', '2025-09-10', 12),
(100, '2025-09-15', '2027-09-15', '2025-09-25', 13),
(400, '2025-10-01', '2027-10-01', '2025-10-10', 14),
(350, '2025-10-10', '2027-10-10', '2025-10-20', 15),
(60,  '2025-10-15', '2026-10-15', '2025-10-25', 16),
(500, '2025-11-01', '2027-11-01', '2025-11-10', 17),
(300, '2025-11-15', '2027-11-15', '2025-11-25', 18),
(90,  '2025-12-01', '2026-12-01', '2025-12-10', 19),
(70,  '2025-12-15', '2026-12-15', '2025-12-25', 20);

-- 3️⃣ SHELF TABLE (20 records)
INSERT INTO shelf (shelf_code, location_description)
VALUES
('A1', 'Zone A - Aisle 1 - Top Shelf'),
('A2', 'Zone A - Aisle 1 - Middle Shelf'),
('A3', 'Zone A - Aisle 1 - Bottom Shelf'),
('B1', 'Zone B - Aisle 2 - Top Shelf'),
('B2', 'Zone B - Aisle 2 - Middle Shelf'),
('B3', 'Zone B - Aisle 2 - Bottom Shelf'),
('C1', 'Zone C - Aisle 3 - Top Shelf'),
('C2', 'Zone C - Aisle 3 - Middle Shelf'),
('C3', 'Zone C - Aisle 3 - Bottom Shelf'),
('D1', 'Zone D - Aisle 4 - Top Shelf'),
('D2', 'Zone D - Aisle 4 - Middle Shelf'),
('D3', 'Zone D - Aisle 4 - Bottom Shelf'),
('E1', 'Zone E - Aisle 5 - Top Shelf'),
('E2', 'Zone E - Aisle 5 - Middle Shelf'),
('E3', 'Zone E - Aisle 5 - Bottom Shelf'),
('F1', 'Zone F - Aisle 6 - Top Shelf'),
('F2', 'Zone F - Aisle 6 - Middle Shelf'),
('F3', 'Zone F - Aisle 6 - Bottom Shelf'),
('G1', 'Zone G - Aisle 7 - Top Shelf'),
('G2', 'Zone G - Aisle 7 - Middle Shelf');

-- 4️⃣ REORDER ALERT TABLE (10 records)
INSERT INTO reorder_alert (product_id, message)
VALUES
(4, 'Stock below reorder level. Please reorder Washing Powder 1kg'),
(5, 'Stock below reorder level. Please reorder Dishwash Liquid 500ml'),
(10, 'Low stock detected for Hand Sanitizer 500ml'),
(16, 'Printer Ink Cartridge nearing out of stock'),
(19, 'Marker Black quantity critically low'),
(20, 'Stapler Medium running out of stock'),
(9, 'Floor Cleaner 1L needs restock soon'),
(8, 'Soap Bar 125g below threshold'),
(14, 'Mouse Wireless stock low'),
(18, 'Pen Blue Ink supply running low');


-- ============================================================
-- 5. INVENTORY TABLE
-- ============================================================
CREATE TABLE inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    batch_id INT NOT NULL,
    shelf_id INT NOT NULL,
    current_quantity INT NOT NULL,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (batch_id) REFERENCES batch(batch_id),
    FOREIGN KEY (shelf_id) REFERENCES shelf(shelf_id)
);

-- ============================================================
-- INSERTING SAMPLE INVENTORY DATA (20 RECORDS)
-- ============================================================
INSERT INTO inventory (batch_id, shelf_id, current_quantity, last_updated)
VALUES
(1, 1, 480, '2025-11-01 10:00:00'),
(2, 2, 290, '2025-11-01 10:30:00'),
(3, 3, 180, '2025-11-02 09:15:00'),
(4, 4, 85,  '2025-11-02 09:30:00'),
(5, 5, 55,  '2025-11-03 08:45:00'),
(6, 6, 240, '2025-11-03 09:00:00'),
(7, 7, 140, '2025-11-03 09:15:00'),
(8, 8, 175, '2025-11-03 09:30:00'),
(9, 9, 115, '2025-11-03 09:45:00'),
(10, 10, 78, '2025-11-03 10:00:00'),
(11, 11, 480, '2025-11-03 10:15:00'),
(12, 12, 245, '2025-11-03 10:30:00'),
(13, 13, 95,  '2025-11-03 10:45:00'),
(14, 14, 390, '2025-11-03 11:00:00'),
(15, 15, 340, '2025-11-03 11:15:00'),
(16, 16, 58,  '2025-11-03 11:30:00'),
(17, 17, 495, '2025-11-03 11:45:00'),
(18, 18, 290, '2025-11-03 12:00:00'),
(19, 19, 88,  '2025-11-03 12:15:00'),
(20, 20, 68,  '2025-11-03 12:30:00');

-- ============================================================
-- OPTIONAL: ADD SHELF REFERENCE TO BATCH TABLE
-- ============================================================
ALTER TABLE batch
ADD COLUMN shelf_id INT,
ADD FOREIGN KEY (shelf_id) REFERENCES shelf(shelf_id);

-- Assign shelf locations to batches (1-to-1 mapping for simplicity)
UPDATE batch SET shelf_id = batch_id;

-- ============================================================
-- END OF SCRIPT
-- ============================================================
use inventory_management;
-- ============================================================
-- INVENTORY MANAGEMENT SYSTEM - FULL SQL SCRIPT
-- Covers All Major DBMS Topics (DDL, DML, DCL, Joins, Views, etc.)
-- ============================================================

-- ============================================================
-- SECTION 1: TABLE CREATION (DDL)
-- ============================================================

CREATE TABLE product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    unit_price DECIMAL(10,2)
);

CREATE TABLE supplier (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(50),
    contact_info VARCHAR(100)
);

CREATE TABLE inventory (
    batch_id INT PRIMARY KEY,
    shelf_id INT,
    product_id INT,
    current_quantity INT,
    last_updated TIMESTAMP
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE order_details (
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

-- ============================================================
-- SECTION 2: INSERTING SAMPLE INVENTORY DATA (20 RECORDS)
-- ============================================================

INSERT INTO inventory (batch_id, shelf_id, current_quantity, last_updated)
VALUES
(1, 1, 480, '2025-11-01 10:00:00'),
(2, 2, 290, '2025-11-01 10:30:00'),
(3, 3, 180, '2025-11-02 09:15:00'),
(4, 4, 85,  '2025-11-02 09:30:00'),
(5, 5, 55,  '2025-11-03 08:45:00'),
(6, 6, 240, '2025-11-03 09:00:00'),
(7, 7, 140, '2025-11-03 09:15:00'),
(8, 8, 175, '2025-11-03 09:30:00'),
(9, 9, 115, '2025-11-03 09:45:00'),
(10, 10, 78, '2025-11-03 10:00:00'),
(11, 11, 480, '2025-11-03 10:15:00'),
(12, 12, 245, '2025-11-03 10:30:00'),
(13, 13, 95,  '2025-11-03 10:45:00'),
(14, 14, 390, '2025-11-03 11:00:00'),
(15, 15, 340, '2025-11-03 11:15:00'),
(16, 16, 58,  '2025-11-03 11:30:00'),
(17, 17, 495, '2025-11-03 11:45:00'),
(18, 18, 290, '2025-11-03 12:00:00'),
(19, 19, 88,  '2025-11-03 12:15:00'),
(20, 20, 68,  '2025-11-03 12:30:00');

-- ============================================================
-- SECTION 3: ADDITIONAL DDL MODIFICATIONS
-- ============================================================

ALTER TABLE inventory ADD COLUMN warehouse_zone VARCHAR(10) DEFAULT 'A1';
ALTER TABLE inventory RENAME COLUMN current_quantity TO available_stock;

CREATE TABLE inventory_audit (
    audit_id SERIAL PRIMARY KEY,
    batch_id INT,
    change_type VARCHAR(20),
    changed_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 4: DML (UPDATE, DELETE, INSERT)
-- ============================================================

UPDATE inventory
SET available_stock = available_stock - 20
WHERE batch_id = 10;

DELETE FROM inventory
WHERE available_stock = 0;

INSERT INTO inventory_audit (batch_id, change_type)
VALUES (10, 'Stock Updated');   

-- ============================================================
-- SECTION 5: DCL (USER PRIVILEGES)
-- ============================================================

CREATE ROLE inv_supervisor;
GRANT SELECT, UPDATE ON inventory TO inv_supervisor;
-- REVOKE DELETE ON inventory FROM inv_supervisor;
-- COMMIT;

-- ============================================================
-- SECTION 6: JOINS
-- ============================================================

SELECT p.product_name, i.batch_id, i.available_stock
FROM product p
JOIN inventory i ON p.product_id = i.batch_id;

SELECT p.product_name, COALESCE(i.available_stock, 0) AS stock
FROM product p
LEFT JOIN inventory i ON p.product_id = i.batch_id;

SELECT i.batch_id, i.available_stock, a.change_type, a.changed_on
FROM inventory i
JOIN inventory_audit a ON i.batch_id = a.batch_id;

-- ============================================================
-- SECTION 7: SUBQUERIES
-- ============================================================

SELECT batch_id, available_stock
FROM inventory
WHERE available_stock < (SELECT AVG(available_stock) FROM inventory);

SELECT batch_id, available_stock
FROM inventory
WHERE available_stock = (SELECT MAX(available_stock) FROM inventory);

SELECT audit_id, batch_id, change_type
FROM inventory_audit
WHERE batch_id IN (
    SELECT batch_id FROM inventory WHERE available_stock < 100
);

-- ============================================================
-- SECTION 8: BUILT-IN FUNCTIONS (Expanded)
-- ============================================================

-- ==============================
-- AGGREGATE FUNCTIONS
-- ==============================

SELECT COUNT(batch_id) AS total_batches FROM inventory;

SELECT COUNT(*) AS low_stock_count FROM inventory WHERE available_stock < 100;

SELECT COUNT(DISTINCT warehouse_zone) AS total_zones FROM inventory;

SELECT AVG(available_stock) AS avg_stock,
       MIN(available_stock) AS min_stock,
       MAX(available_stock) AS max_stock
FROM inventory;

SELECT SUM(available_stock) AS total_stock FROM inventory;

-- ==============================
-- STRING FUNCTIONS
-- ==============================

SELECT CONCAT('Batch-', batch_id, ' has ', available_stock, ' items left.') AS summary
FROM inventory;

SELECT UPPER(product_name) AS upper_name, LOWER(product_name) AS lower_name
FROM product;

SELECT SUBSTR(supplier_name, 1, 5) AS short_name FROM supplier;

SELECT customer_name, LENGTH(customer_name) AS name_length FROM customer;

SELECT CONCAT(product_name, ' [', category, ']') AS product_description FROM product;

-- ==============================
-- DATE & TIME FUNCTIONS
-- ==============================

SELECT batch_id, TO_CHAR(last_updated, 'DD-Mon-YYYY HH:MI AM') AS formatted_time
FROM inventory;

SELECT batch_id,
       DATE(last_updated) AS update_date,
       EXTRACT(HOUR FROM last_updated) AS update_hour
FROM inventory;

SELECT batch_id,
       CURRENT_DATE - DATE(last_updated) AS days_since_update
FROM inventory;

SELECT batch_id, available_stock
FROM inventory
WHERE last_updated >= NOW() - INTERVAL '2 days';

-- ==============================
-- MATHEMATICAL FUNCTIONS
-- ==============================

SELECT product_name, unit_price, ROUND(unit_price) AS rounded_price FROM product;

SELECT product_name, unit_price, (unit_price * 1.10) AS new_price FROM product;

SELECT batch_id, 
       ROUND((available_stock / (SELECT SUM(available_stock) FROM inventory)) * 100, 2) AS stock_percentage
FROM inventory;

-- ==============================
-- CONDITIONAL FUNCTIONS
-- ==============================

SELECT batch_id, available_stock,
       CASE 
           WHEN available_stock > 300 THEN 'High Stock'
           WHEN available_stock BETWEEN 100 AND 300 THEN 'Medium Stock'
           ELSE 'Low Stock'
       END AS stock_category
FROM inventory;

SELECT batch_id, COALESCE(available_stock, 0) AS safe_stock
FROM inventory;

SELECT product_name, unit_price,
       CASE 
           WHEN unit_price > 500 THEN 'Premium'
           WHEN unit_price BETWEEN 100 AND 500 THEN 'Standard'
           ELSE 'Budget'
       END AS price_segment
FROM product;

-- ==============================
-- NESTED FUNCTION COMBINATIONS
-- ==============================

SELECT CONCAT('Zone ', warehouse_zone, ' → ', ROUND(available_stock / 10, 1), ' dozens available.') AS stock_message
FROM inventory;

SELECT ROUND(AVG(available_stock)) AS avg_stock_value,
       CASE 
           WHEN AVG(available_stock) > 300 THEN 'Overall High'
           ELSE 'Overall Moderate'
       END AS stock_status
FROM inventory;

SELECT CONCAT('Batch ', batch_id, ' updated ', CURRENT_DATE - DATE(last_updated), ' days ago') AS update_info
FROM inventory;

-- ============================================================
-- SECTION 9: VIEWS
-- ============================================================

CREATE VIEW low_stock_items AS
SELECT batch_id, available_stock, warehouse_zone
FROM inventory
WHERE available_stock < 100;

SELECT * FROM low_stock_items;

-- ============================================================
-- SECTION 10: SET OPERATIONS
-- ============================================================

SELECT batch_id, warehouse_zone FROM inventory WHERE warehouse_zone = 'A1'
UNION
SELECT batch_id, warehouse_zone FROM inventory WHERE warehouse_zone = 'A2';

SELECT batch_id FROM inventory WHERE warehouse_zone = 'A1'
INTERSECT
SELECT batch_id FROM inventory WHERE available_stock > 200;

SELECT batch_id FROM inventory
EXCEPT
SELECT batch_id FROM inventory_audit;

-- ============================================================
-- SECTION 11: TRANSACTIONS
-- ============================================================

START TRANSACTION;
UPDATE inventory SET available_stock = available_stock - 50 WHERE batch_id = 5;
INSERT INTO inventory_audit (batch_id, change_type) VALUES (5, 'Shipment Dispatched');
COMMIT;

-- ============================================================
-- SECTION 12: MODERN SQL (JSON SUPPORT)
-- ============================================================

CREATE TABLE warehouse_info (
    id SERIAL PRIMARY KEY,
    warehouse_data JSONB
);

INSERT INTO warehouse_info (warehouse_data)
VALUES ('{"zone":"A1","capacity":5000,"manager":"Ravi"}');

SELECT warehouse_data->>'manager' AS manager_name
FROM warehouse_info
WHERE warehouse_data->>'zone' = 'A1';

-- ============================================================
-- END OF SCRIPT
-- ============================================================
 ALTER TABLE product 
ADD COLUMN quantity INT DEFAULT 0,
ADD COLUMN reorder_level INT DEFAULT 10;

ALTER TABLE batch
ADD COLUMN batch_quantity INT;

