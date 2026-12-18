select * FROM products;

TRUNCATE TABLE products;

ALTER TABLE products 
MODIFY Product_ID VARCHAR(50),
MODIFY Product_Name VARCHAR(255),
MODIFY Category VARCHAR(100),
MODIFY Sub_Category VARCHAR(100);

SET GLOBAL local_infile = 1;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/products.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Product_ID, Product_Name, Category, Sub_Category);


SELECT 
  COUNT(*) AS total,
  COUNT(DISTINCT Product_ID) AS unicos
FROM products;






SELECT COUNT(*) FROM products;
SHOW VARIABLES LIKE 'secure_file_priv';