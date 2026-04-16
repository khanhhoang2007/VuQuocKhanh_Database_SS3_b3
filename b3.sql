CREATE DATABASE ss3_b3;
USE ss3_b3;

CREATE TABLE customers (
    customerid INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    lastpurchasedate DATE,
    status VARCHAR(20),
    gender VARCHAR(10),
    dateofbirth DATE,
    points INT,
    address VARCHAR(255)
);

INSERT INTO customers (fullname, email, city, lastpurchasedate, status)
VALUES
('nguyen van a', 'anv@gmail.com', 'ha noi', '2025-05-20', 'active'),
('tran thi b', 'btt@gmail.com', 'ha noi', '2026-02-10', 'active'),
('le van c', NULL, 'ha noi', '2025-01-15', 'active'),
('pham minh d', 'dpm@gmail.com', 'ha noi', '2024-12-01', 'locked'),
('hoang an e', 'eha@gmail.com', 'tp hcm', '2025-03-01', 'active');

-- 1. I/O bài toán
-- Input:
-- bảng: customers
-- cột dùng: fullname, email, city, lastpurchasedate, status
-- Output:
-- fullname
-- email

-- Sai lầm của SELECT:
-- lấy toàn bộ cột không cần thiết
-- tốn tài nguyên (CPU, RAM, I/O)
-- làm chậm hệ thống vì bảng rất lớn
-- → gây nghẽn hiệu năng

-- 2. Logic lọc
-- city = Hà Nội
-- email không được NULL
-- status khác Locked
-- lastpurchasedate <= 01/10/2025 (6 tháng trước 01/04/2026)

-- 3. SQL
SELECT fullname, email
FROM customers
WHERE city = 'ha noi'
  AND email IS NOT NULL
  AND status <> 'locked'
  AND lastpurchasedate <= '2025-10-01';