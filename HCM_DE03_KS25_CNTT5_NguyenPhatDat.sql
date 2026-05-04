
-- 1. Tạo Database
DROP DATABASE IF EXISTS MechKeyStore;
CREATE DATABASE MechKeyStore;
USE MechKeyStore;

-- 2. Tạo các bảng dữ liệu với ràng buộc
CREATE TABLE Product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    manufacturer VARCHAR(100),
    price DECIMAL(15, 2) NOT NULL CHECK (price >= 0),
    stock_quantity INT DEFAULT 0
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2) DEFAULT 0,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price_at_sale DECIMAL(15, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- 3. Thêm cột category vào bảng Product
ALTER TABLE Product ADD COLUMN category VARCHAR(50);

-- 4. Đổi tên cột manufacturer thành brand
ALTER TABLE Product CHANGE COLUMN manufacturer brand VARCHAR(100);

-- 5. Lệnh xóa bảng (Chỉ viết theo yêu cầu đề bài, đã comment lại)
-- DROP TABLE Order_Detail;
-- DROP TABLE Orders;


-- PHẦN 3: THAO TÁC DỮ LIỆU (DML)
---------------------------------------------------------
-- 1. Thêm 5 bản ghi cho mỗi bảng
INSERT INTO Customer (fullname, email, phone, address) VALUES 
('Nguyen Phat Dat', 'dat.np@gmail.com', '0901234567', 'TP.HCM'),
('Le Minh Tri', 'triminh@gmail.com', '0908889991', NULL), -- Khách chưa có địa chỉ để test câu xóa
('Tran Thi Thu', 'thutran@gmail.com', '0907776665', 'Ha Noi'),
('Hoang Van Nam', 'namhoang@gmail.com', '0905554443', 'Da Nang'),
('Vu Hoang Anh', 'anhvu@gmail.com', '0902223334', 'Can Tho');

INSERT INTO Product (product_name, brand, price, stock_quantity, category) VALUES 
('Aula F75 Ice Blue', 'Aula', 1250000, 20, 'Keyboard'),
('Aula F87 Retro', 'Aula', 1450000, 8, 'Keyboard'), -- Tồn kho < 10
('Keychron K10 Pro', 'Keychron', 2800000, 15, 'Keyboard'),
('Gateron Yellow Switch v3', 'Gateron', 450000, 100, 'Switch'),
('GMK Mecha Keycaps', 'Custom', 4200000, 3, 'Keycap'); -- Tồn kho < 10

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES 
(1, '2026-04-05 10:00:00', 5250000), -- Tổng tiền > 5tr
(3, '2026-04-12 15:30:00', 1450000),
(4, '2026-04-20 09:15:00', 2800000),
(5, '2026-03-25 11:00:00', 450000), -- Tháng 3 để test lọc tháng 4
(1, '2026-04-28 14:00:00', 6000000); -- Tổng tiền > 5tr

INSERT INTO Order_Detail (order_id, product_id, quantity, unit_price_at_sale) VALUES 
(1, 1, 1, 1250000),
(1, 5, 1, 4000000),
(2, 2, 1, 1450000),
(3, 3, 1, 2800000),
(5, 5, 1, 4200000);

-- 2. Tăng giá bán thêm 10% cho thương hiệu 'Aula'
UPDATE Product SET price = price * 1.1 WHERE brand = 'Aula';

-- 3. Xóa khách hàng chưa cung cấp địa chỉ
DELETE FROM Customer WHERE address IS NULL OR address = '';


-- PHẦN 4: TRUY VẤN DỮ LIỆU CƠ BẢN
---------------------------------------------------------
-- 1. Sản phẩm có đơn giá từ 1.000.000 đến 3.000.000 VNĐ
SELECT * FROM Product 
WHERE price BETWEEN 1000000 AND 3000000;

-- 2. Danh sách đơn hàng tháng 04 năm 2026
SELECT * FROM Orders 
WHERE order_date >= '2026-04-01' AND order_date <= '2026-04-30 23:59:59';

-- 3. Sản phẩm có tên chứa 'Aula'
SELECT * FROM Product 
WHERE product_name LIKE '%Aula%';

-- 4. Mã khách hàng và tổng tiền đơn hàng > 5.000.000 VNĐ
SELECT customer_id, total_amount 
FROM Orders 
WHERE total_amount > 5000000;

-- 5. Sản phẩm tồn kho dưới 10
SELECT * FROM Product 
WHERE stock_quantity < 10;