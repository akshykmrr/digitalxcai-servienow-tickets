SELECT
ticket_created_month
, ticket_created_year
, COUNT(inc_number) AS ticket_count
, ROUND(EXTRACT(EPOCH FROM (AVG(resolved_at_clean - sys_created_on_clean)))/3600, 2) AS average_resolution_in_hrs
, ROUND(COUNT(CASE WHEN inc_state = 'Closed' THEN inc_number ELSE NULL END)
/ NULLIF(COUNT(inc_number)::numeric, 0), 2) * 100 AS closed_rate
FROM {{ref('stg_tickets')}}
GROUP BY ticket_created_month, ticket_created_year