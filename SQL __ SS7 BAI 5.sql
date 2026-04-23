CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

INSERT INTO Courses (title, price) VALUES 
('Lập trình Python cơ bản', 500.00),
('Data Science chuyên sâu', 1200.00),
('Thiết kế đồ họa với Canva', 300.00),
('Marketing kỹ thuật số', 750.00),
('Kỹ năng giao tiếp trong kinh doanh', 450.00),
('Quản trị dự án (PMP)', 1500.00),
('Tiếng Anh cho người đi làm', 600.00),
('Nấu ăn món Á - Âu', 350.00);


SELECT 
    title AS 'Tên khóa học', 
    price AS 'Giá hiện tại', 
    price - (SELECT AVG(price) FROM Courses) AS 'Price_Difference'
FROM 
    Courses;
    
    
    
--     Với cách dùng Scalar Subquery này, ngay cả khi thêm 1.000 khóa học nữa vào bảng,\
--  câu lệnh SELECT vẫn sẽ tự động cập nhật giá trị trung bình mới nhất mà không cần sửa code.