select * FROM customer_interactions;

/*Basic Extraction & Aliasing: Retrieve the customer_name, service_category, and revenue_kes for all interactions. Rename revenue_kes to amount_paid and service_category to product in your output.*/

select customer_name, service_category as 'product', revenue_kes as 'amount_paid'
from customer_interactions;

/* Filtering by Category & Status: Find all interactions in the Nairobi region where the issue was not resolved (is_resolved = FALSE). Display the customer's name, service category, and resolution time. */

select customer_name, service_category, resolution_time_mins,region
from customer_interactions
where region = 'Nairobi'
and is_resolved = 0;

-- /*Multiple Conditions: List all Prepaid customers who used either the App or USSD channels and gave a CSAT score of 5*/

select * from customer_interactions
where plan_type = 'Prepaid'
and (channel = 'App' or channel = 'USSD');

-- -- /**/

-- -- /*Top Revenue Generators: Display the top 5 highest-earning interactions (revenue_kes) across the entire dataset. Show the customer_name, region, plan_type, and revenue_kes.*/

select customer_name, region, plan_type, revenue_kes
from customer_interactions
order by revenue_kes desc
limit 5;

-- /*Slowest Resolutions: Find the 3 unresolved interactions (is_resolved = FALSE) that took the longest time to handle (resolution_time_mins)*/

select * from customer_interactions
where is_resolved = 0
order by resolution_time_mins desc 
LIMIT 3;         

-- -- /*Recent High-Value Postpaid Tickets: Retrieve the 4 most recent Postpaid interactions (by interaction_date) where the revenue was greater than 3,000.*/

select * from customer_interactions
where plan_type = 'Postpaid'
and revenue_kes > 3000
order by interaction_date desc;

-- /*Regional Performance: Calculate the total revenue (SUM) and total number of interactions (COUNT) for each region. Alias the calculated columns as total_revenue and ticket_count, and sort the results from highest to lowest total revenue.*/

select region,
sum(revenue_kes) as 'total_revenue', count(interaction_id) as 'ticket_count'
from customer_interactions
group by region;


select channel, avg(resolution_time_mins), avg(csat_score)
from customer_interactions
group by channel, resolution_time_mins;