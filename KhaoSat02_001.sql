CREATE DATABASE LibraryDB;
USE LibraryDB;

-- PHẦN 1: Tạo CSDL và các bảng (15 điểm)
-- 1. Bảng Books
CREATE TABLE Books (
book_id VARCHAR(5) PRIMARY KEY,
title VARCHAR(150) NOT NULL UNIQUE,
author VARCHAR(100) NOT NULL,
category VARCHAR(50) NOT NULL,
price DECIMAL(10,2) NOT NULL CHECK (price > 0),
status VARCHAR(20) NOT NULL DEFAULT 'Available',
published_year INT
);

-- 2. Bảng Members
CREATE TABLE Members (
member_id VARCHAR(5) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
phone VARCHAR(15) NOT NULL,
membership_type VARCHAR(50) NOT NULL
);

-- 3. Bảng Loans
CREATE TABLE Loans (
loan_id INT PRIMARY KEY AUTO_INCREMENT,
book_id VARCHAR(5) NOT NULL,
member_id VARCHAR(5) NOT NULL,
loan_date DATE NOT NULL,
return_date DATE,
FOREIGN KEY (book_id) REFERENCES Books(book_id),
FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- 4. Bảng Fines
CREATE TABLE Fines (
fine_id INT PRIMARY KEY AUTO_INCREMENT,
loan_id INT NOT NULL,
fine_amount DECIMAL(10,2) NOT NULL,
fine_reason VARCHAR(255) NOT NULL,
FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);

-- PHẦN 2: Chèn dữ liệu và Thao tác (10 điểm)
-- 1. Chèn dữ liệu bảng Books
INSERT INTO Books (book_id, title, author, category, price, status, published_year) 
VALUES
('B01', 'Đất rừng phương Nam', 'Đoàn Giỏi', 'Tiểu thuyết', 120000.00, 'Available', 2020),
('B02', 'Lập trình Python', 'Nguyễn Anh', 'Công nghệ', 250000.00, 'Borrowed', 2022),
('B03', 'Kỹ thuật lập trình C', 'Lê Nam', 'Công nghệ', 180000.00, 'Available', 2021),
('B04', 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 85000.00, 'Borrowed', 2019),
('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);

-- 2. Chèn dữ liệu bảng Members
INSERT INTO Members (member_id, full_name, email, phone, membership_type) 
VALUES
('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');

-- 3. Chèn dữ liệu bảng Loans
INSERT INTO Loans (loan_id, book_id, member_id, loan_date, return_date) 
VALUES
(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
(2, 'B04', 'M03', '2025-11-12', NULL),
(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
(4, 'B02', 'M05', '2025-12-01', NULL),
(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
(6, 'B05', 'M03', '2025-12-10', NULL);

-- 4. Chèn dữ liệu bảng Fines
INSERT INTO Fines (fine_id, loan_id, fine_amount, fine_reason) 
VALUES
(1, 1, 15000.00, 'Quá hạn 5 ngày'),
(2, 3, 5000.00, 'Làm rách trang sách'),
(3, 5, 20000.00, 'Quá hạn 7 ngày');

-- Cập nhật/xóa dữ liệu
-- Cập nhật membership_type của độc giả 'M01' thành 'Teacher'.
UPDATE Members 
SET membership_type = 'Teacher' 
WHERE member_id = 'M01';

-- Tăng giá sách (price) thêm 5% cho các sách thuộc thể loại 'Công nghệ'.
UPDATE Books 
SET price = price * 1.05 
WHERE category = 'Công nghệ';

-- Xóa các khoản phạt (Fines) có số tiền (fine_amount) nhỏ hơn 10,000.
DELETE FROM Fines 
WHERE fine_amount < 10000;

-- Cập nhật status của tất cả các cuốn sách có năm xuất bản (published_year) trước năm 2020 thành 'Lost'. 
UPDATE Books 
SET status = 'Lost' 
WHERE published_year < 2020;

-- Cập nhật return_date thành ngày hiện tại cho tất cả các đơn mượn (Loans) của độc giả có mã 'M01' mà chưa trả sách (đang có return_date là NULL)
UPDATE Loans 
SET return_date = CURDATE()
WHERE member_id = 'M01' AND return_date IS NULL;


-- PHẦN 3: Truy vấn dữ liệu (55 điểm)

-- 1.
SELECT * 
FROM Books
WHERE price BETWEEN 100000 AND 500000;

-- 2.
SELECT full_name, email 
FROM Members 
WHERE full_name LIKE 'Nguyễn%';

-- 3.
SELECT title, author 
FROM Books 
ORDER BY price DESC;

-- 4.
SELECT * 
FROM Books 
ORDER BY published_year DESC 
LIMIT 3;

-- 5.
SELECT * 
FROM Loans 
WHERE loan_date BETWEEN '2025-11-01' AND '2025-11-30';

-- 6. 
SELECT *
FROM Books 
WHERE title LIKE 'L%' OR title LIKE '%n';

-- 7. 
SELECT * 
FROM Loans 
WHERE loan_date BETWEEN '2025-11-01' AND '2025-12-15';

-- 8. 
SELECT member_id, full_name, phone 
FROM Members 
ORDER BY full_name ASC;

-- Truy vấn nâng cao

-- 1.
SELECT l.loan_id, m.full_name, b.title, l.loan_date
FROM Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE m.membership_type = 'Student';

-- 2. 
SELECT category, COUNT(*) AS so_luong_sach 
FROM Books 
GROUP BY category;

-- 3. 
SELECT m.member_id, m.full_name, COUNT(l.loan_id) AS tong_lan_muon
FROM Members m
LEFT JOIN Loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.full_name;

-- 4
SELECT b.book_id, b.title, b.author
FROM Books b
LEFT JOIN Loans l ON b.book_id = l.book_id
WHERE l.book_id IS NULL;

-- 5
SELECT m.full_name, SUM(f.fine_amount) AS total_fine
FROM Members m
JOIN Loans l ON m.member_id = l.member_id
JOIN Fines f ON l.loan_id = f.loan_id
GROUP BY m.member_id, m.full_name;



