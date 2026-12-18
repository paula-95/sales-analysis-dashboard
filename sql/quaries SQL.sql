Sales by Category//Ventas por categoria:

SELECT
    p.Category,
    ROUND(SUM(s.Sales),2) AS Total_Sales
FROM sales s
JOIN products p
ON s.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY Total_Sales DESC;

Profit by Category//Ganancias por categoria

SELECT
    p.Category,
    ROUND(SUM(s.Profit),2) AS Total_Profit
FROM sales s
JOIN products p
ON s.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY Total_Profit DESC;

Top 10 Most Profitable Products//top 10 productos mas rentables//

SELECT
    p.Product_Name,
    ROUND(SUM(s.Profit),2) AS Profit
FROM sales s
JOIN products p
ON s.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Profit DESC
LIMIT 10;