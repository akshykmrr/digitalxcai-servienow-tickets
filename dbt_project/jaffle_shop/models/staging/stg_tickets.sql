{{ config(materialized='table') }}
SELECT DISTINCT
inc_business_service
, inc_category
, inc_number
, inc_priority
, NULLIF(inc_sla_due, 'UNKNOWN') as inc_sla_due
, CAST(inc_sys_created_on AS TIMESTAMP) AS sys_created_on_clean
, CAST(inc_resolved_at AS TIMESTAMP) AS resolved_at_clean
, EXTRACT('year' FROM CAST(inc_sys_created_on AS TIMESTAMP)) AS ticket_created_year
, EXTRACT('month' FROM CAST(inc_sys_created_on AS TIMESTAMP)) AS ticket_created_month
, EXTRACT('day' FROM CAST(inc_sys_created_on AS TIMESTAMP)) AS ticket_created_day
, inc_assigned_to
, inc_state
, inc_cmdb_ci
, inc_caller_id
, inc_short_description
, inc_assignment_group
, inc_close_code
, inc_close_notes
FROM raw_tickets