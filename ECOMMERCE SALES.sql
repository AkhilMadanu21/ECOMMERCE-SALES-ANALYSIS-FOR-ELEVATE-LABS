use Ecommerce_sales;
select * from customers;
select * from order_details;
select * from orders;
select * from payments;
select * from products;

#1.	Who are the top 5 customers by total revenue generated?

SELECT o.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    round(SUM(p.amount),0) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY o.customer_id, full_name
ORDER BY total_revenue DESC
LIMIT 5;

# 2. What is the total sales amount for each month?
SELECT monthname(order_date) AS order_month,
    round(SUM(p.amount),0) AS monthly_sales
FROM orders o
JOIN payments p ON o.order_id = p.order_id
GROUP BY order_month
ORDER BY order_month;

#3.	What is the average order value for each customer?
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    ROUND(AVG(p.amount),0) AS avg_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.customer_id, full_name
ORDER BY customer_id ;


#4.	Which 10 products generated the highest total revenue?
SELECT  p.product_id,
    p.product_name,
    ROUND(SUM(od.quantity * od.unit_price),0) AS total_revenue
FROM order_details od
JOIN products p ON od.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 10;


#5.	Which customers have never made a payment?
SELECT c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

#6.	What are the top 5 most ordered products by quantity?
SELECT  p.product_id,
    p.product_name,
   ROUND(SUM(od.quantity),0) AS total_quantity_ordered
FROM order_details od
JOIN products p ON od.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_ordered DESC
LIMIT 5;


#7.	Which orders have a payment date later than the order date?
SELECT  o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    o.order_date,
    p.payment_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_date > o.order_date;


#8.	What is the total revenue and number of unique customers for each product category?
SELECT 
    p.category,
    ROUND(SUM(od.quantity * od.unit_price),0) AS total_revenue,
    COUNT(DISTINCT o.customer_id) AS unique_customers
FROM order_details od
JOIN products p ON od.product_id = p.product_id
JOIN orders o ON od.order_id = o.order_id
GROUP BY p.category;


#9.	Which customers have placed more than one order?
SELECT c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, full_name
HAVING order_count > 1;

#10. What is the total revenue collected by each payment method?
SELECT p.payment_method,
    ROUND(SUM(p.amount),0) AS total_revenue
FROM payments p
GROUP BY p.payment_method;




