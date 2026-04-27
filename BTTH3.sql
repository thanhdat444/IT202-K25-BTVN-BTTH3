CREATE DATABASE BOOK_WORM;

USE BOOK_WORM;

CREATE TABLE authors(
	authorID INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT NOT NULL,
    nationality VARCHAR(100) DEFAULT 'Việt Nam'
);

CREATE TABLE books(
	bookID INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    publish_year YEAR NOT NULL,
    authorID INT,
    FOREIGN KEY(authorID) REFERENCES authors(authorID)
);

CREATE TABLE customers(
	customerID INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE books
MODIFY price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(price >= 0);

ALTER TABLE customers
MODIFY email VARCHAR(100) NOT NULL UNIQUE,
MODIFY phone VARCHAR(15) NOT NULL UNIQUE;

INSERT INTO authors(full_name, birth_year, nationality) 
VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books(book_name, category, price, publish_year, authorID) 
VALUES
('Mắt Biếc', 'Văn học', 50000, 1990, 1),
('Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'Văn học', 60000, 2008, 1),
('Tôi Thấy Hoa Vàng Trên Cỏ Xanh', 'Văn học', 70000, 2010, 1),

('Án Mạng Trên Sông Nile', 'Trinh thám', 80000, 1937, 2),
('Vụ Án Mạng Ở Nhà Mục Sư', 'Trinh thám', 75000, 1930, 2),

('Đắc Nhân Tâm', 'Kỹ năng', 90000, 1936, 3),
('Quẳng Gánh Lo Đi Và Vui Sống', 'Kỹ năng', 85000, 1948, 3),
('Nghệ Thuật Giao Tiếp', 'Kỹ năng', 88000, 1940, 3);

INSERT INTO customers(full_name, email, phone) 
VALUES
('Trần Văn A', 'tva@gmail.com', '0900000001'),
('Nguyễn Thị B', 'ntb@gmail.com', '0900000002'),
('Lê Văn C', 'lvc@gmail.com', '0900000003'),
('Phạm Thị D', 'ptd@gmail.com', '0900000004'),
('Nguyễn Kim Thành Đạt', 'nktd@gmail.com', '0900000005');

-- Trùng Email
INSERT INTO customers(full_name, email, phone) VALUES
('Test Trùng Email', 'nktd1@gmail.com', '0900000099');

-- Lệnh trên sẽ BỊ LỖI vì:
-- Cột email đã được đặt ràng buộc UNIQUE trong bảng customers.
-- Điều này đảm bảo mỗi khách hàng chỉ có 1 email duy nhất.
-- Khi cố tình chèn email trùng ('nktd@gmail.com'),
-- Sẽ từ chối và báo lỗi:
-- Duplicate entry 'nktd@gmail.com' for key 'customers.email'

SELECT * FROM books
WHERE category = 'Trinh thám'
AND price < 100000;

SELECT * FROM customers
WHERE email LIKE '%@gmail.com';

SELECT * FROM books
ORDER BY price DESC LIMIT 3;

SET SQL_SAFE_UPDATES = 0;

UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;