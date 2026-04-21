CREATE DATABASE danhgia_customer;
USE danhgia_customer;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customerName VARCHAR(200) NOT NULL
);

CREATE TABLE Hotel (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotelName VARCHAR(200) NOT NULL,
    starRating INT CHECK (starRating BETWEEN 1 AND 5)
);

CREATE TABLE Booking (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    hotel_id INT,
    total_price DECIMAL(15, 2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotel(hotel_id)
);
-- Thêm khách hàng
INSERT INTO Customer (customerName) VALUES
('Nguyen Van A'),
('Tran Thi B'),
('Le Van C'),
('Pham Thi D'),
('Hoang Van E');

-- Thêm khách sạn
INSERT INTO Hotel (hotelName, starRating) VALUES
('Sunrise Hotel', 5),
('Ocean View', 4),
('Mountain Retreat', 3),
('City Lights Hotel', 4),
('Budget Inn', 2);

-- Thêm booking
INSERT INTO Booking (customer_id, hotel_id, total_price, status) VALUES
(1, 1, 2500000.00, 'confirmed'),
(2, 2, 1800000.00, 'pending'),
(3, 3, 1200000.00, 'cancelled'),
(4, 4, 2000000.00, 'confirmed'),
(5, 5, 800000.00, 'confirmed'),
(1, 2, 1500000.00, 'pending'),
(2, 3, 1100000.00, 'confirmed');
SELECT 
    Customer.customerName AS customer_name,   
    Hotel.starRating AS hotel_star_rating,
    SUM(Booking.total_price) AS total_spent
FROM Booking
JOIN Customer 
    ON Booking.customer_id = Customer.customer_id
JOIN Hotel 
ON Booking.hotel_id = Hotel.hotel_id
WHERE Booking.status = 'COMPLETED'
GROUP BY 
    Customer.customer_id,
    Customer.customerName,
    Hotel.starRating
HAVING SUM(Booking.total_price) > 50000000
ORDER BY 
    Hotel.starRating DESC,  
    total_spent DESC;                                              