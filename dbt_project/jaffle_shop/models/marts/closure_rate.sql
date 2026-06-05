SELECT
	inc_assignment_group
	, ROUND(COUNT(CASE WHEN inc_state = 'Closed' THEN inc_number ELSE NULL END)
	/ NULLIF(COUNT(inc_number)::numeric, 0), 2) * 100 AS closed_rate
FROM {{ref('stg_tickets')}}
	GROUP BY inc_assignment_group
