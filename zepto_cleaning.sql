USE zepto_project;

SELECT COUNT(*) FROM zepto;
SELECT * FROM zepto LIMIT 10;

SELECT * FROM zepto 
WHERE name IS NULL 
   OR Category IS NULL 
   OR mrp IS NULL 
   OR discountedSellingPrice IS NULL;

SELECT * FROM zepto 
WHERE mrp = 0 OR discountedSellingPrice = 0;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM zepto WHERE mrp = 0;


UPDATE zepto
SET mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;

SET SQL_SAFE_UPDATES = 1;

SELECT name, mrp, discountedSellingPrice FROM zepto LIMIT 10;