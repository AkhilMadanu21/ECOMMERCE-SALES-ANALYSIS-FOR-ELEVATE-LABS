# ECOMMERCE-SALES-ANALYSIS-FOR-ELEVATE-LABS

<img width="670" height="441" alt="image" src="https://github.com/user-attachments/assets/46a5db2c-f5a3-4c88-80ab-373d11af3569" />

Intermediate-level SQL project using a customer, orders, and payments dataset. Includes 10 real-world business questions with optimized SQL queries demonstrating JOINs, aggregations, grouping, and date functions.

This project demonstrates **intermediate-level SQL skills** using a simulated retail database. The dataset includes customers, orders, order details, products, and payments. Through SQL queries, we answer 10 practical business questions using concepts like joins, aggregations, filters, grouping, and date functions.

---

## 📚 Tools Used

- SQL (MySQL)
- Relational Database Design
- CSV Files as Tables

---

## 📁 Datasets

Stored in the `/datasets` folder:
- `customers.csv`
- `orders.csv`
- `order_details.csv`
- `products.csv`
- `payments.csv`

---

## ❓ SQL Questions and Queries

### 1. Who are the top 5 customers by total revenue generated?

```sql
SELECT 
    o.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    SUM(p.amount) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY o.customer_id, full_name
ORDER BY total_revenue DESC
LIMIT 5;
```



### 2. What is the total sales amount for each month?
```sql

SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    SUM(p.amount) AS monthly_sales
FROM orders o
JOIN payments p ON o.order_id = p.order_id
GROUP BY order_month
ORDER BY order_month;
```




### 3. What is the average order value for each customer?
```sql

SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    AVG(p.amount) AS avg_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.customer_id, full_name;
```



### 4. Which 10 products generated the highest total revenue?
```sql

SELECT 
    p.product_id,
    p.product_name,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM order_details od
JOIN products p ON od.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 10;
```


### 5. Which customers have never made a payment?
```sql
Copy
Edit
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;
```


### 6. What are the top 5 most ordered products by quantity?
```sql

SELECT 
    p.product_id,
    p.product_name,
    SUM(od.quantity) AS total_quantity_ordered
FROM order_details od
JOIN products p ON od.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_ordered DESC
LIMIT 5;
```


### 7. Which orders have a payment date later than the order date?
```sql

SELECT 
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    o.order_date,
    p.payment_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_date > o.order_date;
```


### 8. What is the total revenue and number of unique customers for each product category?
```sql
Copy
Edit
SELECT 
    p.category,
    SUM(od.quantity * od.unit_price) AS total_revenue,
    COUNT(DISTINCT o.customer_id) AS unique_customers
FROM order_details od
JOIN products p ON od.product_id = p.product_id
JOIN orders o ON od.order_id = o.order_id
GROUP BY p.category;
```


### 9. Which customers have placed more than one order?
```sql
Copy
Edit
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, full_name
HAVING order_count > 1;
```


### 10. What is the total revenue collected by each payment method?
```sql

SELECT 
    p.payment_method,
    SUM(p.amount) AS total_revenue
FROM payments p
GROUP BY p.payment_method;
```



📌 Author
Akhil Madanu
🔗 Portfolio Website
📂 More Projects on GitHub


