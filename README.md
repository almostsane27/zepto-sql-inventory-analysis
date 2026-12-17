# Zepto Quick-Commerce Inventory & Pricing Analysis (SQL)

## Overview
Cleaned and analyzed 3,700+ product SKUs across 14 categories from the **Zepto Inventory dataset** (`zepto_v2.csv`) using MySQL to identify pricing gaps, high-discount trends, stockout risks, and potential inventory revenue distribution.

## Data Cleaning (`zepto_cleaning.sql`)
- Verified total imported rows and previewed schema consistency across all columns.
- Checked for `NULL` values across key columns (`name`, `Category`, `mrp`, `discountedSellingPrice`).
- Identified and removed invalid records where `mrp = 0`.
- Converted `mrp` and `discountedSellingPrice` from **paise to Rupees (₹)** (`mrp / 100.0`).

## Business Analysis & SQL Skills Used (`zepto_analysis.sql`)
- **Q1 — Discount Analysis (`DISTINCT`, `ORDER BY`, `LIMIT`):** Identified the top 10 highest-discount products to see which items rely most on promotions.
- **Q2 — Stockout Risk (`WHERE`, filtering):** Flagged high-MRP (> ₹300) products currently marked out of stock, highlighting potential lost revenue.
- **Q3 — Revenue Estimation (`GROUP BY`, `SUM`):** Calculated estimated potential inventory revenue (`discountedSellingPrice * availableQuantity`) per category.
- **Q4 — Weight Segmentation (`CASE WHEN`):** Grouped SKUs into *Low* (< 250g), *Medium* (250g–1kg), and *Bulk* (> 1kg) tiers for delivery and storage planning.
- **Q5 — Top Products per Category (`CTE`, `DENSE_RANK` Window Function):** Ranked the top 3 most expensive products within each category.

## Key Findings (from MySQL Query Outputs)
- **Top Revenue Categories (Q3):** **Cooking Essentials** and **Munchies** tied at the top with **₹3,37,131** each in estimated inventory revenue, followed by **Personal Care** and **Paan Corner** (**₹2,70,849** each). **Fruits & Vegetables** had the lowest estimated revenue (**₹10,846**).
- **Highest Discounts Found (Q1):** **51% off** on **Dukes Waffy** wafers (Chocolate, Orange, and Strawberry flavors in *Biscuits*, MRP ₹45), followed by **50% off** on several **Ceres Foods** instant liquid masalas (*Cooking Essentials*, *Meats, Fish & Eggs*, and *Munchies*, MRP ₹220).
- **High-Value Stockouts (Q2):** **8** distinct high-MRP (> ₹300) product listings were flagged as out of stock, led by **Patanjali Cow's Ghee** (**₹565**) and **MamyPoko Pants Standard Diapers, Extra Large** (**₹399**), followed by **Aashirvaad Atta With Multigrains** (**₹315**) and **Everest Kashmiri Lal Chilli Powder** (**₹310**).
- **Flagship High-MRP Items (Q5):** Using `DENSE_RANK()`, the highest-priced item in *Cooking Essentials* was **Borges Extra Light Olive Oil Bottle** (**₹2,600**), while *Beverages* peaked at **Amulya Dairy Whitener** (**₹380**).

## Tools Used
- **Database:** MySQL / MySQL Workbench
- **Dataset:** Zepto Inventory Dataset (`zepto_v2.csv`, Kaggle)
- **Concepts:** Data Cleaning, Aggregations, Conditional Logic (`CASE WHEN`), CTEs, Window Functions (`DENSE_RANK`)
