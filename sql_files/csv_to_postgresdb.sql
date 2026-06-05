CREATE TABLE raw_tickets (
inc_business_service TEXT
, inc_category TEXT
, inc_number TEXT
, inc_priority TEXT
, inc_sla_due TEXT
, inc_sys_created_on TEXT
, inc_resolved_at TEXT
, inc_assigned_to TEXT
, inc_state TEXT
, inc_cmdb_ci TEXT
, inc_caller_id TEXT
, inc_short_description TEXT
, inc_assignment_group TEXT
, inc_close_code TEXT
, inc_close_notes TEXT
);

SELECT * FROM raw_tickets;

SELECT COUNT(*) FROM raw_tickets; 
-- 4999

SELECT
COUNT(*) AS total_tickets
, COUNT(DISTINCT inc_number) AS unique_tickets
FROM raw_tickets;
-- total_tickets = 4999, unique_tickets = 1870

SELECT
inc_sys_created_on
, inc_resolved_at
, inc_sla_due
FROM raw_tickets
LIMIT 10;

SELECT DISTINCT
inc_priority
FROM raw_tickets;
-- "3 - Moderate"
-- "4 - Low"
-- "1 - Critical"
-- "2 - High"

SELECT
inc_priority
, COUNT(*)
FROM raw_tickets
GROUP BY inc_priority;
-- "3 - Moderate"	2658
-- "4 - Low"	1768
-- "1 - Critical"	19
-- "2 - High"	554

SELECT DISTINCT
inc_state
FROM raw_tickets;
-- "New"
-- "Canceled"
-- "In Progress"
-- "On Hold"
-- "Closed"

SELECT
inc_state
, COUNT(*)
FROM raw_tickets
GROUP BY inc_state;
-- "New"	2
-- "Canceled"	92
-- "In Progress"	17
-- "On Hold"	2
-- "Closed"	4886

SELECT DISTINCT LEFT(inc_sys_created_on, 10)
FROM raw_tickets;
-- 2 distinct dates - "04-10-2018" and "03-10-2018"

SELECT DISTINCT LEFT(inc_resolved_at, 10)
FROM raw_tickets;
-- 39 distinct dates, null

SELECT DISTINCT inc_sla_due
FROM raw_tickets;
-- "UNKNOWN"
