/*
--Question:What is the conversion rate through the sales funnel for the last 30 days?
-- Why? To find the conversion rate of customers through the sales funnel
*/
-- 01 Define sales funnel and different stages
WITH funnel_stages as (

SELECT 
	COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) as stage_1_view,
	COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END) as stage_2_cart,
	COUNT(DISTINCT CASE WHEN event_type = 'checkout_start' THEN user_id END) as stage_3_checkout,
	COUNT(DISTINCT CASE WHEN event_type = 'payment_info' THEN user_id END) as stage_4_payment,
	COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) as stage_5_purchase

FROM user_events

WHERE event_date >= DATEADD(DAY, -30, (select max(event_date) from user_events))
)

SELECT * FROM funnel_stages



-- 02 Conversion rate through the funnel
WITH funnel_stages as (

SELECT 
	COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) as stage_1_view,
	COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END) as stage_2_cart,
	COUNT(DISTINCT CASE WHEN event_type = 'checkout_start' THEN user_id END) as stage_3_checkout,
	COUNT(DISTINCT CASE WHEN event_type = 'payment_info' THEN user_id END) as stage_4_payment,
	COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) as stage_5_purchase

FROM user_events

WHERE event_date >= DATEADD(DAY, -30, (select max(event_date) from user_events))
)

SELECT 
stage_1_view,
stage_2_cart,
ROUND(stage_2_cart * 100 / stage_1_view,1) AS view_to_cart_rate,

stage_3_checkout,
ROUND(stage_3_checkout * 100 / stage_2_cart,1 ) AS cart_to_checkout_rate,

stage_4_payment,
ROUND(stage_4_payment * 100 / stage_3_checkout,1) AS checkout_to_payment_rate,

stage_5_purchase,
ROUND(stage_5_purchase * 100 / stage_4_payment ,1) AS payment_to_purchase_rate,

ROUND(stage_5_purchase * 100 / stage_1_view ,1) AS overall_rate

FROM funnel_stages

