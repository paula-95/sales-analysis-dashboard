LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales.csv'
INTO TABLE sales
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Row_ID,
    Order_ID,
    Customer_ID,
    Product_ID,
    @Order_Date,
    @Ship_Date,
    Ship_Mode,
    Sales,
    Quantity,
    Discount,
    Profit
)
SET
    Order_Date = STR_TO_DATE(@Order_Date,'%m/%d/%Y'),
    Ship_Date  = STR_TO_DATE(@Ship_Date,'%m/%d/%Y');
    
    SELECT * FROM products; 

SELECT COUNT(*) FROM sales;
SELECT COUNT(*) FROM customers;

show variables	LIKE 'secure_file_priv';

//creacion de tabla sales :

salesCREATE TABLE sales (
    Row_ID INT PRIMARY KEY,
    Order_ID VARCHAR(20),

    Customer_ID VARCHAR(20),
    Product_ID VARCHAR(50),

    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(50),

    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(4,2),
    Profit DECIMAL(10,2),

    FOREIGN KEY (Customer_ID)
        REFERENCES customers(Customer_ID),

    FOREIGN KEY (Product_ID)
        REFERENCES products(Product_ID)
);