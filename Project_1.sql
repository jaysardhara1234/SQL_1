CREATE DATABASE IF NOT EXISTS PROJECT_1;

USE PROJECT_1;

CREATE TABLE Customers (
    Customer_ID int PRIMARY KEY auto_increment ,
    Name VARCHAR(100) ,
    Email VARCHAR(100) ,
    Address VARCHAR(255)
);

INSERT INTO Customers (Name, Email, Address) VALUES
('Aarav Patel', 'aarav.patel@example.com', '12 MG Road, Ahmedabad, Gujarat'),
('Priya Sharma', 'priya.sharma@example.com', '45 Park Street, Kolkata, West Bengal'),
('Rohan Mehta', 'rohan.mehta@example.com', '78 Sector 22, Chandigarh'),
('Sneha Nair', 'sneha.nair@example.com', '102 Marine Drive, Mumbai, Maharashtra'),
('Arjun Verma', 'arjun.verma@example.com', '56 Connaught Place, New Delhi'),
('Kavya Reddy', 'kavya.reddy@example.com', '89 Banjara Hills, Hyderabad, Telangana'),
('Vihaan Singh', 'vihaan.singh@example.com', '23 Civil Lines, Jaipur, Rajasthan'),
('Meera Das', 'meera.das@example.com', '67 Kharavel Nagar, Bhubaneswar, Odisha'),
('Ishaan Khanna', 'ishaan.khanna@example.com', '32 Brigade Road, Bengaluru, Karnataka'),
('Diya Chatterjee', 'diya.chatterjee@example.com', '14 Salt Lake City, Kolkata, West Bengal');


select * from customers;

update customers 
set address = '11 Kalawad Road,Rajkot,Gujarat'
where customer_ID = 1;

delete from customer where customer_id = 5;

SELECT * FROM customers
WHERE name LIKE 'A%';


-- 1st table over --


CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT ,
    order_date DATE ,
    Total_Amount int,
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);


INSERT INTO Orders (Customer_ID, order_date, Total_Amount) VALUES
(1, '2025-01-05', 2450),
(2, '2025-01-12', 1320),
(3, '2025-01-18', 560),
(4, '2025-02-03', 2999),
(5, '2025-02-07', 870),
(6, '2025-02-10', 1250),
(7, '2025-02-15', 345),
(8, '2025-03-01', 4500),
(9, '2025-03-04', 1850),
(10, '2025-03-09', 650);

select * from orders 
where customer_id = 7;

update orders
set total_amount = 3000
where order_id = 4;

select * from orders;

delete from orders where order_id = 9;

select max(Total_Amount) as highest_order from orders;
select min(Total_Amount) as lowest_order from orders;
select avg(Total_Amount) as average_order from orders;


-- 2nd table over --


CREATE TABLE Products (
    Product_ID INT PRIMARY KEY AUTO_INCREMENT,
    Product_Name VARCHAR(100) ,
    Price int,
    Stock INT CHECK (Stock >= 0)
);

INSERT INTO Products (Product_Name, Price, Stock) VALUES
('Wireless Mouse', 750, 120),
('Mechanical Keyboard', 3200, 85),
('USB-C Charger', 1250, 150),
('Bluetooth Headphones', 2800, 65),
('LED Monitor 24-inch', 10500, 40),
('External Hard Drive 1TB', 4500, 50),
('Web Camera HD', 1600, 75),
('Laptop Stand', 950, 90),
('HDMI Cable 2m', 350, 200),
('Smartphone 128GB', 22500, 35);

select * from products order by price desc;

update products
set price = 1000
where Product_ID = 3;

select * from products 
where price between 500 and 2000;

select max(price) as highest_price from products ;
select min(price) as lowest_price from products;

-- 3rd table over --


CREATE TABLE OrderDetails (
    OrderDetail_ID INT PRIMARY KEY AUTO_INCREMENT,
    Order_ID INT ,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    Product_ID INT ,
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID),
    Quantity INT CHECK (Quantity > 0),
    Sub_Amount int
);

INSERT INTO OrderDetails (Order_ID, Product_ID, Quantity, Sub_Amount) VALUES
(1, 3, 2, 2500.00),
(2, 5, 4, 10500.00),
(3, 1, 3, 2250.00),
(4, 4, 2, 5600.00),
(5, 10, 4, 22500.00),
(6, 6, 1, 4500.00),
(7, 8, 2, 1900.00),
(8, 2, 2, 3100.00),
(9, 7, 1, 8900.00),
(10,9, 2, 5200.00);

select * from OrderDetails
where Product_ID = 8;

select sum(Sub_Amount) as Total_Revenue from OrderDetails;

SELECT Product_ID,SUM(Quantity) AS Total_Quantity_Ordered FROM OrderDetails 
GROUP BY Product_ID ORDER BY Total_Quantity_Ordered DESC 
LIMIT 3;

SELECT COUNT(Product_ID) AS Times_Sold FROM OrderDetails 
WHERE Product_ID = 9 ;

-- project over --