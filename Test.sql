CREATE DATABASE ShopManager;
USE ShopManager;
CREATE TABLE Categories (
    Category_id INT PRIMARY KEY AUTO_INCREMENT,  
    Category_name VARCHAR(100) NOT NULL         
);
CREATE TABLE Products (
    Product_id INT PRIMARY KEY AUTO_INCREMENT,   
    Product_name VARCHAR(100) NOT NULL,    
    Price DECIMAL(15,0) NOT NULL,                 
    Stock INT NOT NULL,                          
    Category_id INT,                             
    FOREIGN KEY (Category_id) REFERENCES Categories(Category_id)
);CREATE DATABASE ShopManager;
CREATE TABLE Categories (
    Catogories_ID INT AUTO_INCREMENT PRIMARY KEY,
    Catogories_Name VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    Product_id INT PRIMARY KEY AUTO_INCREMENT,   
    Product_name VARCHAR(100) NOT NULL,    
    Price DECIMAL(15,0) NOT NULL,                 
    Stock INT NOT NULL,                          
    Category_id INT,                             
    FOREIGN KEY (Category_id) REFERENCES Categories(Category_id)
);
INSERT INTO Categories value 
('Điện tử','Thời trang'); 
INSERT INTO Products(Product_name, Price , Stock , Category_id) value  (
('Iphone 15', 2500000, 10 , 1),
('SamsumS23', 2000000, 5,1),
('Áo sơ mi nam', '500000', 50, 2),
( 'Giày thể thao', 12000000, 20, 2)
);
UPDATE Products
SET Price = 26000000
WHERE Product_name = 'Iphone 15';

UPDATE Products
SET Stock = Stock + 10
WHERE Category_id = (
    SELECT Category_ID 
    FROM Categories 
    WHERE Category_Name = 'Điện tử'
);
DELETE FROM Products
WHERE Product_id = 4;

DELETE FROM Products
WHERE Price < 1000000;
SELECT * FROM Products;

SELECT * FROM Products
WHERE Stock > 15;
