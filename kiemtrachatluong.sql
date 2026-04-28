CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Customer (
    CustomerID VARCHAR(10) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Address VARCHAR(255),
    Phone VARCHAR(15)
);

CREATE TABLE Product (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(15,2) NOT NULL,
    HangSanXuat VARCHAR(100)
);

CREATE TABLE `Order` (
    OrderID VARCHAR(10) PRIMARY KEY,
    CustomerID VARCHAR(10),
    OrderDate DATE,
    FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID)
);

CREATE TABLE Order_Detail (
    OrderID VARCHAR(10),
    ProductID VARCHAR(10),
    Quantity INT,
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID)
        REFERENCES `Order`(OrderID),
    FOREIGN KEY (ProductID)
        REFERENCES Product(ProductID)
);

ALTER TABLE `Order`
ADD GhiChu TEXT;

ALTER TABLE Product
CHANGE HangSanXuat NhaSanXuat VARCHAR(100);

INSERT INTO Customer VALUES
('KH001','Nguyen Van A','TP HCM','0901234567'),
('KH002','Tran Thi B','Ha Noi','0912345678'),
('KH003','Le Van C','Da Nang',NULL),
('KH004','Pham Thi D','Can Tho','0934567890'),
('KH005','Hoang Van E','Hue',NULL);

INSERT INTO Product VALUES
('SP001','iPhone 14',20000000,'Apple'),
('SP002','MacBook Air M2',25000000,'Apple'),
('SP003','Samsung Galaxy S23',18000000,'Samsung'),
('SP004','Dell XPS 13',22000000,'Dell'),
('SP005','iPad Air',15000000,'Apple');

INSERT INTO `Order`
(OrderID, CustomerID, OrderDate, GhiChu)
VALUES
('DH001','KH001','2024-01-01','Giao nhanh'),
('DH002','KH002','2024-01-02',''),
('DH003','KH003','2024-01-03',''),
('DH004','KH004','2024-01-04',''),
('DH005','KH005','2024-01-05','');

INSERT INTO Order_Detail VALUES
('DH001','SP001',1),
('DH001','SP002',1),
('DH002','SP003',2),
('DH003','SP002',1),
('DH004','SP005',3);

UPDATE Product
SET Price = Price * 1.10
WHERE NhaSanXuat = 'Apple';

DELETE FROM Customer
WHERE Phone IS NULL;

SELECT *
FROM Product
WHERE Price BETWEEN 10000000 AND 20000000;

SELECT p.ProductName
FROM Product p
JOIN Order_Detail od
ON p.ProductID = od.ProductID
WHERE od.OrderID = 'DH001';

SELECT c.*
FROM Customer c
JOIN `Order` o
ON c.CustomerID = o.CustomerID
JOIN Order_Detail od
ON o.OrderID = od.OrderID
JOIN Product p
ON od.ProductID = p.ProductID
WHERE p.ProductName = 'MacBook Air M2';

DROP TABLE Order_Detail;
DROP TABLE `Order`;