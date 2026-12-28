# E-Commerce Funnel & Revenue Analytics
## Introduction
This is a deep analysis on E-Commerce Funnel and Revenue analysis. This project focuses on customers' behaviour in the sales funnel, the best returning traffic source based on costumers' conversion as well as revenue trend analysis. 
  
  SQL queries? Check them out here:
  - [Sales Funnel Analysis](01_sales_funnel.sql/)
  - [Traffic Source Analysis](02_traffic_source.sql/)
  - [Time Conversion Analysis](03_time_conversion.sql/)
  - [Revenue Trend Analysis](04_revenue_trend.sql/)
 

## Data Overview

This dataset represents sales activity for an e-commerce business. The 
goal of this analysis is to uncover key insights into customer behavior
including how many users visit the site, how many go on to purchase, 
time-to-conversion across funnel stages, revenue trends, and which 
traffic sources drive the most valuable customers.

   ## The Dataset  

Columns and what they signify:

- Event_id:	Unique identifier for each individual event
- User_id:	Identifies which user performed the action 
- Event_type:	The specific action taken (page_view, add_to_cart, checkout_start, payment_info, purchase) .
- Event_date:	Full timestamp (date + time, down to fractional seconds) of when the event occurred — enables time-to-conversion analysis
- Product_id:	Identifies which product the event relates to (e.g. which product was viewed/added/purchased)
- Amount:	Revenue value which only populated (non-NULL) on purchase events, NULL for all other event types, since only a purchase has a monetary value
- Traffic_source:	How the user arrived (organic, social, paid_ads, email) . 
- Week_day:	Day of the week the event occurred . 

## Business Question
Customer acquisition has increased, but revenue has not grown in line with it. The business needs to understand why customers growth aren't translating into proportionate revenue and and how can the business optimize its traffic sources and sales funnel to increase revenue?

## Tools I used
For my analysis in the e-commerce business, I made good use of various tools such as:

- **SQL Server:** The core database engine used to store and query the 
  `user_events` data . This is where all analysis and querying was performed.
- **SSMS (SQL Server Management Studio):** Used to write, test, and execute 
  all SQL queries directly against the database before finalizing each script.
- **VS Code:** Used to organize and refine the finished queries into 
  separate, well-documented files ahead of pushing them to GitHub.
- **Git and GitHub:** Used for version control and to host the project 
  publicly, making the analysis and code accessible for review.

 ## The Analysis
  Each query in this analysis was specific to solve different key problem in the e-commerce business. 

## 1. Sales Funnel Analysis

This analysis was aimed at examining customer behavior through the sales 
funnel , tracking how many users visit the website and their successive 
numbers at each stage, down to final purchase.

I also calculated the conversion rate between each consecutive stage in 
the funnel, to see what percentage of users successfully moved from one 
stage to the next.

**File:** [Sales Funnel Analysis](01_sales_funnel.sql/)

## 2. Traffic Source Analysis

This analysis shows customers gained from each traffic source, alongside 
their path through the sales funnel. This is essential to pinpoint traffic 
sources with strong potential to convert to purchase, versus those that 
do not convert efficiently.

I also performed a conversion analysis to determine the number of 
customers who eventually purchased from each traffic source. This helps 
identify which traffic source to maximize investment in, and which to 
scale back.

Finally, I performed a weekday traffic analysis, aimed at identifying 
which day brings in the most viewers to the website from each traffic 
source.

**File:** [Traffic Source Analysis](02_traffic_source.sql/)

## 3. Time-to-Conversion Analysis

This analysis measures the average time customers spend on the 
e-commerce website before eventually purchasing. It helps identify any 
potential bottlenecks in the funnel stages that could be causing delays and potentially leading to customer loss.

**File:**[Time Conversion Analysis](03_time_conversion.sql/)

## 4. Revenue and Order Trend Analysis

This analysis tracks overall revenue, order volume, and per-unit 
monetization metrics over the last 30 days, to understand how 
efficiently traffic is being converted into revenue.

**File:** [Revenue Trend Analysis](04_revenue_trend.sql/)


  ## Analysis and Recommendations
1.*Sales Funnel Analysis*:

This analysis uncovers customer behavior through the sales 
funnel , tracking how many users visit the website and their successive 
numbers at each stage, down to final purchase.

The initial stage of the funnel (view to cart) experienced a steep 
drop-off, with only 31% of visitors adding a product to cart which is  normal , as many visitors browse without intent to buy. 
However, the final stage showed strong purchase intent, with very few 
users abandoning between payment and purchase.

**Recommendation:** The business should prioritize traffic sources that 
bring in higher-intent visitors, to reduce the volume of uninterested 
users who drop off at the viewing stage and drive down the view-to-cart 
rate.
**File:** [Sales Funnel Analysis](01_sales_funnel.sql/)

2.*Traffic Source*: 
The result shows customers gained from each traffic source, alongside 
their path through the sales funnel. This is essential to pinpoint traffic 
sources with strong potential to convert to purchase, versus those that 
do not convert efficiently.

The finding indicates that email has the highest conversion efficiency (62% view-to-cart, 
33% overall), despite driving the lowest volume of the four sources. 
Social drives strong traffic (1,253 views) but converts worst (only 13% 
overall), making it the weakest channel per visitor. Sunday and Monday 
bring the highest average users across all traffic sources, while 
Thursday sees the lowest.

**Recommendation:** Prioritize email and paid_ads for growth, as they 
convert most efficiently, email in particular punches above its 
traffic volume. Investigate why social underperforms (targeting, offer 
mismatch, or traffic quality) before increasing spend there. Schedule 
campaigns and promotions around Sunday–Monday to capture peak traffic.

**File:** [Traffic Source Analysis](02_traffic_source.sql/)
3.*Time to Conversion*:

There is no problem with the time taken at the funnel stages as it takes only average of 24 mins to execute.

4.*Revenue and Order Analysis*: 

Out of 4,268 visitors, 708 converted to buyers 
(~16.6% conversion), generating $76,037.93 in revenue at an average 
order value of $107.40. Revenue per visitor stands at $17.82, showing 
meaningful room to grow either the conversion rate or the visitor base.
**File:** [Revenue Trend Analysis](04_revenue_trend.sql/)
## What I Learnt

- **Complex Querying:** I strengthened advanced SQL skills, including 
  CTEs, WHERE clauses, and the DATEADD function to limit analysis to the 
  last 30 days. I also became comfortable using CASE statements for 
  conditional logic both for conditional aggregation (e.g. counting 
  or summing only when a condition is met) and for custom sort ordering.
- **Aggregation Functions:** I gained a solid grasp of aggregation 
  functions including AVG(), COUNT(), SUM(), and MIN(), among others.
- **Analytical Thinking:** This project sharpened my ability to think 
  critically like an analyst. Solid business analysis requires strong 
  analytical thinking, which this project helped me develop and apply.

## Closing Thoughts

This project strengthened my SQL skills and provided valuable insights 
into e-commerce customer behavior. The findings from the funnel, 
revenue, and traffic source analyses can help the business focus its 
efforts on the highest-converting channels while addressing drop-off 
points in the customer journey. This exploration highlights the 
importance of data-driven decision-making in optimizing an e-commerce 
platform's performance.
