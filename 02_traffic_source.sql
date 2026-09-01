/*
--Question:Tracking the traffic sources for the last 30 days
-- Why? It help to highlight the best returnig traffic source for the business
*/
--1.0 Define the track traffic sources
WITH source_traf AS (
	SELECT
	    event_type,
		COUNT(DISTINCT CASE WHEN traffic_source = 'organic'THEN user_id END) AS via_organic,
		COUNT(DISTINCT CASE WHEN traffic_source = 'social'THEN user_id END) AS via_social,
		COUNT(DISTINCT CASE WHEN traffic_source = 'paid_ads'THEN user_id END) AS via_paid_ads,
		COUNT(DISTINCT CASE WHEN traffic_source = 'email'THEN user_id END) AS via_email

	FROM user_events

	WHERE event_date >= DATEADD(DAY,-30,(select max(event_date) from user_events))
	group by event_type
)

SELECT * FROM source_traf

--2.0 traffic source
-- Highlight the traffic at view,chart and purchases stages. 
-- Perform the conversion rate for each traffic source at each stage of the funnel
	WITH source_funnel AS (
	SELECT
	traffic_source,
	COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) as _views,
	COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END) as chart,
	COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) as purchase

FROM user_events

WHERE event_date >= DATEADD(DAY, -30, (select max(event_date) from user_events))
GROUP BY traffic_source
)
SELECT 
traffic_source,
_views,
chart,
purchase,
(chart * 100 /_views) AS chart_conversion_rate,
(purchase * 100 /_views) AS purchase_conversion_rate,
(purchase * 100 /chart) AS chart_to_purchase_conversion_rate
FROM source_funnel
ORDER BY purchase DESC
	;

--0.3 Which day gives greater return for each traffic source?
-- Why? To find the best day for each traffic source to get more return
WITH ads_day AS (
	SELECT
	    week_day,
		COUNT(DISTINCT CASE WHEN traffic_source = 'organic'THEN user_id END) AS via_organic,
		COUNT(DISTINCT CASE WHEN traffic_source = 'social'THEN user_id END) AS via_social,
		COUNT(DISTINCT CASE WHEN traffic_source = 'paid_ads'THEN user_id END) AS via_paid_ads,
		COUNT(DISTINCT CASE WHEN traffic_source = 'email'THEN user_id END) AS via_email

	FROM user_events

	WHERE event_date >= DATEADD(DAY,-30,(select max(event_date) from user_events))
	group by week_day
)

SELECT 
    week_day,
    via_organic,
    via_social,
    via_paid_ads,
    via_email,
    via_organic + via_social + via_paid_ads + via_email AS total_users,
	(via_organic + via_social + via_paid_ads + via_email)/4 AS avg_users
FROM ads_day
ORDER BY
	CASE week_day
		WHEN 'Monday' THEN 1
		WHEN 'Tuesday' THEN 2
		WHEN 'Wednesday' THEN 3
		WHEN 'Thursday' THEN 4
		WHEN 'Friday' THEN 5
		WHEN 'Saturday' THEN 6
		WHEN 'Sunday' THEN 7
	END;
