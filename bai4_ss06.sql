/*
Cách 1: Lọc trễ (Bad Practice)
SELECT hotel_id
FROM Bookings
GROUP BY hotel_id
HAVING 
    COUNT(CASE WHEN status = 'COMPLETED' THEN 1 END) >= 50
    AND AVG(CASE WHEN status = 'COMPLETED' THEN total_price END) > 3000000;
Cách 2: Lọc sớm (Clean Code – Tối ưu)
SELECT hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;
Cách 1:
Database phải scan + group hàng triệu dòng
Tạo bảng tạm (temp table) lớn
Sau đó mới lọc → double work
Cách 2:
WHERE chạy trước → giảm dataset từ đầu
GROUP BY chạy trên tập nhỏ
→ tiết kiệm tài nguyên cực lớn
*/ 

USE sesion06;
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT,
    status VARCHAR(20),
    total_price INT
);
INSERT INTO Orders (hotel_id, status, total_price)
 VALUES
(1,'COMPLETED',3500000),
(1,'COMPLETED',3600000),
(1,'COMPLETED',3700000),
(1,'COMPLETED',3800000),
(1,'COMPLETED',3900000),
(1,'COMPLETED',4000000),
(1,'COMPLETED',4100000),
(1,'COMPLETED',4200000),
(1,'COMPLETED',4300000),
(1,'COMPLETED',4400000),
(1,'COMPLETED',4500000),
(1,'COMPLETED',4600000),
(1,'COMPLETED',4700000),
(1,'COMPLETED',4800000),
(1,'COMPLETED',4900000),
(1,'COMPLETED',3500000),
(1,'COMPLETED',3600000),
(1,'COMPLETED',3700000),
(1,'COMPLETED',3800000),
(1,'COMPLETED',3900000);

INSERT INTO Orders (hotel_id, status, total_price) VALUES
(2,'COMPLETED',4000000),
(2,'COMPLETED',4200000),
(2,'COMPLETED',4200000),
(2,'COMPLETED',4300000),
(2,'COMPLETED',4400000),
(2,'COMPLETED',4500000),
(2,'COMPLETED',4600000),
(2,'COMPLETED',4700000),
(2,'COMPLETED',4800000),
(2,'COMPLETED',4900000),
(2,'COMPLETED',3500000),
(2,'COMPLETED',3600000),
(2,'COMPLETED',3700000),
(2,'COMPLETED',3800000),
(2,'COMPLETED',4500000);

INSERT INTO Orders (hotel_id, status, total_price) VALUES
(3,'COMPLETED',1000000),
(3,'COMPLETED',1200000),
(3,'COMPLETED',1500000);

SELECT hotel_id
FROM Orders
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 10
    AND AVG(total_price) > 3000000;