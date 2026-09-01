/*
--Question:What is the time conversion for each stages 
-- Why? To find the average time taken by users to convert from one stage to another
*/
-- time to conversion analysis
	WITH user_journey AS (
	SELECT
	user_id,
	MIN(CASE WHEN event_type = 'page_view' THEN event_date END) as view_time,
	MIN(CASE WHEN event_type = 'add_to_cart' THEN event_date END) as chart_time,
	MIN(CASE WHEN event_type = 'purchase' THEN event_date END) as purchase_time

FROM user_events

WHERE event_date >= DATEADD(DAY, -30, (select max(event_date) from user_events))
GROUP BY user_id
HAVING MIN(CASE WHEN event_type = 'purchase' THEN event_date END) IS NOT NULL
)

SELECT 
COUNT(*) AS converted_users,
ROUND(AVG(DATEDIFF(MINUTE,view_time,chart_time)),2) AS avg_view_to_chart_minute,
ROUND(AVG(DATEDIFF(MINUTE,chart_time,purchase_time)),2) AS avg_chart_to_purchase_minute,
ROUND(AVG(DATEDIFF(MINUTE,view_time,purchase_time)),2) AS avg_overall_minute
FROM user_journey;
