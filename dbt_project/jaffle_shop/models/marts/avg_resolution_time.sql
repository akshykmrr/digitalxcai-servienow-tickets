SELECT
	inc_category
	, inc_priority
	, ROUND(EXTRACT(EPOCH FROM (AVG(resolved_at_clean - sys_created_on_clean)))/3600, 2) AS average_resolution_in_hrs
FROM {{ref('stg_tickets')}}
	GROUP BY inc_category, inc_priority;