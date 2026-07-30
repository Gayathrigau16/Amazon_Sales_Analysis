CREATE DATABASE Amazon_Sales;
USE Amazon_Sales;

CREATE TABLE amazon (
    product_id VARCHAR(100),
    product_name TEXT,
    category TEXT,
    discounted_price VARCHAR(100),
    actual_price VARCHAR(50),
    discount_percentage VARCHAR(50),
    rating VARCHAR(50),
    rating_count VARCHAR(50),
    about_product LONGTEXT,
    user_id LONGTEXT,
    user_name LONGTEXT,
    review_id LONGTEXT,
    review_title LONGTEXT,
    review_content LONGTEXT,
    img_link TEXT,
    product_link TEXT
);

SELECT * FROM amazon LIMIT 10;
SELECT COUNT(*) AS total_products FROM amazon;

SELECT AVG(rating) AS average_rating FROM amazon;

SELECT category,COUNT(*) AS total_products
FROM amazon
GROUP BY category
ORDER BY total_products DESC;

SELECT product_name, rating
FROM amazon
ORDER BY rating DESC
LIMIT 10;

SELECT product_name,rating_count
FROM amazon
ORDER BY rating_count DESC
LIMIT 10;

SELECT product_name, discount_percentage
FROM amazon
ORDER BY discount_percentage
LIMIT 10;

SELECT product_name, actual_price
FROM amazon
ORDER BY actual_price
LIMIT 10;

SELECT product_name, discounted_price
FROM amazon
ORDER BY discounted_price
LIMIT 10;

SELECT category, 
AVG(discount_percentage) AS avg_discount
FROM amazon
GROUP BY category;

