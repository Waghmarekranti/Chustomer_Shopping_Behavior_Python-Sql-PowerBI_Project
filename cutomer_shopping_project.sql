create database customer_behavior;
use customer_behavior;

select * from customer;


# Questions

-- Q1.What is the Total Revenue generrated by male vs female customer
select gender,sum(purchase_amount) as revenue
from customer
group by gender;

-- Q2 Which customer used a discount but still spent more than the average purchase amount
select customer_id,purchase_amount
from customer
where discount_applied = "Yes" and purchase_amount >=(select avg(purchase_amount) from customer);

-- Q3. Which sre the top 5 products with hightest avreage rating
select item_purchased ,avg(review_rating) as "Average product rating"
from customer
group by item_purchased
order by avg(review_rating) desc
limit 5;

-- Q4.Compare avg purchase amount  between  standard  and express shipping
SELECT shipping_type, 
ROUND(AVG(purchase_amount), 2) AS avg_purchase
FROM customer
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type;

-- Q5.Do subscribed customers spend more ? compare avg  spend and total revenue between subscribers and non subscribers
SELECT subscription_status,
ROUND(AVG(purchase_amount), 2) AS avg_spend,
SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY subscription_status;

-- Q6.Which 5 products have the highest percentage of purchases eith discount applied
SELECT item_purchased,
ROUND(SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS discount_percentage
FROM customer
GROUP BY item_purchased
ORDER BY discount_percentage DESC
LIMIT 5;

-- Q7..Who are the top 5 highest spending customers?
SELECT customer_id, SUM(purchase_amount) AS total_spent
FROM customer
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5; 

-- Q8.Which customers spend more than average?
SELECT customer_id, purchase_amount
FROM customer
WHERE purchase_amount > (
    SELECT AVG(purchase_amount) FROM customer
);

-- Q9.Are customers whos are repeat buyers(more than 5 previous purchases also likely subcribed
SELECT subscription_status,
       COUNT(*) AS total_customers
FROM customer
WHERE previous_purchases > 5
GROUP BY subscription_status;

-- Q10.What is seasonal revenue trend?
SELECT season, SUM(purchase_amount) AS revenue
FROM customer
GROUP BY season;

-- Q11.Which payment method is most used?
SELECT payment_method, COUNT(*) AS usage_count
FROM customer
GROUP BY payment_method
ORDER BY usage_count DESC;

-- Q12. What is average purchase amount by location?
SELECT location, ROUND(AVG(purchase_amount),2) AS avg_spend
FROM customer
GROUP BY location;