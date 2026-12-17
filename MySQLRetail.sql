select * from customer_table;

-- what is the total revenue male vs female?
select gender, sum(purchase_amount) as revenue
from customer_table
group by gender;

-- which customer used discount but purchased more than average amount?
SELECT customer_id, purchase_amount, discount_applied
FROM customer_table
WHERE discount_applied = 'Yes' 
  AND purchase_amount >= (SELECT AVG(purchase_amount) FROM customer_table);

-- what top 5 products with highest average review rating---
SELECT item_purchased, ROUND(AVG(review_rating), 2) AS Average_review_rating
FROM customer_table
GROUP BY item_purchased
ORDER BY Average_review_rating DESC  -- Using the alias instead of rewriting the formula
LIMIT 5;

-- compare the average Purchase Amounts between Standard and express shipping--

Select shipping_type, AVG(purchase_amount) as Average_Purchase_Amount
from customer_table
where shipping_type = 'Standard' or shipping_type = 'Express' -- where shipping_type in ('Standard', 'Express')
group by shipping_type;

-- do subscribed customers spend more? 
-- Compare average spend and total revenue between subscriber and non-subscriber

Select subscription_status,
COUNT(customer_id) as total_customers,
ROUND(avg(purchase_amount),2) as average_spent,
ROUND(sum(purchase_amount),2) as total_revenue
from customer_table
group by subscription_status
order by total_revenue, average_spent desc;

-- which product has got the highest percentage of purchases with discounts applied?--

Select item_purchased,
ROUND(100 * sum(CASE WHEN discount_applied = 'Yes' then 1 else 0 END)/COUNT(*), 2) as discount_rate
from customer_table
group by item_purchased
order by discount_rate desc
limit 10;

-- Sgement customer into New, Returning, loyal based on their total 
-- number of previous purchases, show count of each segment

with customer_type as (
select customer_id, previous_purchases,
CASE
	WHEN previous_purchases = 1 THEN 'New'
    WHEN previous_purchases Between 2 and 10 then 'Returning'
    ELSE 'Loyal'
    END AS customer_Segment
from customer_table
)

Select customer_segment, count(*) as 'Number of customers'
from customer_type
group by customer_segment;

-- what are the top 3 purchased products in each category?

with total_items as (
select category, item_purchased,
COUNT(customer_id) as total_orders,
row_number() over(partition by category order by count(customer_id) DESC) as item_rank
from customer_table
group by category, item_purchased
)

select item_rank, category, item_purchased, total_orders
from total_items
where item_rank <= 3;

-- are customer who are repeat buyer (more than 5 purchases) also likely to subscribe?
select subscription_status,
count(customer_id) as repeat_buyers
from customer_table
where previous_purchases > 5
group by subscription_status;

-- what is the revenue contribution of each age group?

Select	age_group, SUM(purchase_amount) as revenue
from customer_table
group by age_group;
