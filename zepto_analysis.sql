--  Top 10 best-value products based on discount percentage

SELECT DISTINCT name, Category, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

--  High-MRP products (above ₹300) that are currently Out of Stock

SELECT DISTINCT name, Category, mrp
FROM zepto
WHERE outOfStock = 'TRUE' AND mrp > 300
ORDER BY mrp DESC;

-- Estimated potential inventory revenue per category

SELECT Category,
       SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY Category
ORDER BY total_revenue DESC;

-- Segment products into Low, Medium, and Bulk weight categories

SELECT name, weightInGms,
       CASE 
           WHEN weightInGms < 250 THEN 'Low'
           WHEN weightInGms BETWEEN 250 AND 1000 THEN 'Medium'
           ELSE 'Bulk'
       END AS weight_category
FROM zepto;

-- Rank top 3 most expensive products in each category (Window Function)

WITH ranked_products AS (
    SELECT Category, name, mrp,
           DENSE_RANK() OVER(PARTITION BY Category ORDER BY mrp DESC) AS rnk
    FROM zepto
)
SELECT * FROM ranked_products WHERE rnk <= 3;