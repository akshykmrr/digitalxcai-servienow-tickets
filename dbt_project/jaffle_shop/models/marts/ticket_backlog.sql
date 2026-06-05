SELECT
    inc_priority,
    COUNT(*) AS open_tickets
FROM {{ref('stg_tickets')}}
WHERE inc_state <> 'Closed'
GROUP BY inc_priority