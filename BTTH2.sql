CREATE DATABASE USER_db;
USE USER_db;

CREATE TABLE author (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    birth_year YEAR,
    nationality VARCHAR(20)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(50) NOT NULL,
    category VARCHAR(20) NOT NULL,
    author_id INT,
    price DECIMAL(15,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year YEAR,
    FOREIGN KEY (author_id) REFERENCES author(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(11) NOT NULL UNIQUE,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO author (full_name, birth_year, nationality)
VALUES 
('Nguyễn Đức Puy',2007,'Việt Nam'),
('Nguyễn Đức Kuy',2006,'Việt Nam'),
('Nguyễn Đức Tuy',2005,'Việt Nam'),
('Nguyễn Đức Duy',2004,'Việt Nam'),
('Nguyễn Đức Fuy',2003,'Việt Nam');

SELECT * FROM author;

INSERT INTO books (book_name, category, author_id, price, publish_year)
VALUES
('Hoa sũa', 'Văn học', 1, 80000, 1990),
('Rain', 'Trinh thám', 2, 150000, 1997),
('Lastime', 'Kỹ năng', 3, 120000, 1987),
('Sai rồi', 'Kỹ năng', 4, 140000, 2000),
('In love', 'Văn học', 5, 120000, 1997),
('WRONG TIMES ', 'khoa học', 1, 120000, 1997),
('LAB RADAR', 'viễn tưởng', 2, 120000, 1997),
('DANGRANGTO', 'Văn học', 3, 120000, 1997);

SELECT * FROM books;

INSERT INTO customers (full_name, email, phone)
VALUES
('Tran Van A', 'a@gmail.com', '0123456789'),
('Le Thi B', 'b@gmail.com', '0987654321'),
('Pham Van C', 'c@gmail.com', '0912345678'),
('Nguyen Van D', 'd@gmail.com', '0934567890'),
('Tran Thi E', 'e@gmail.com', '0978123456');

SELECT * FROM customers;

INSERT INTO customers (full_name, email, phone)
VALUES ('Tran Thi E', 'e@gmail.com', '0978123456');


-- Error Code: 1062. Duplicate entry 'e@gmail.com' for key 'customers.email' dữ liệu email có ràng buộc UNIQUE nên nếu như có trùng email thì nó sẽ báo lỗi mà ko chạy được chương trình để nhập dữ liệu vào bảng
