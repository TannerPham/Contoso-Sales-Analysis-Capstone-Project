EXPLAIN analyze
SELECT 
	customerkey,
	cleaned_name,
	cohort_year,
	max(orderdate) AS last_purchase_date,
	max(first_purchase_date) AS  first_purchase_date
FROM
	cohort_analysis
GROUP BY
	customerkey, cleaned_name,cohort_year
	;
WITH cust_last_purchases as(
SELECT 
	customerkey,
	cleaned_name,
	orderdate,
	row_number() OVER (PARTITION BY customerkey ORDER BY orderdate desc) AS rn,
	 first_purchase_date,
	 cohort_year
FROM
	cohort_analysis
	
)
,

churned_customers AS (
SELECT 
	customerkey,
	cleaned_name,
	orderdate AS last_purchase_date,
	cohort_year,
	CASE 
		WHEN orderdate < (SELECT max(orderdate) FROM sales)::date - INTERVAL '6 MONTHS' THEN 'Churned'
		ELSE 'Active'
	END AS customer_status
	
FROM cust_last_purchases 
WHERE rn = 1
	AND first_purchase_date < (SELECT max(orderdate) FROM sales)::date - INTERVAL '6 MONTHS'
)

SELECT
	cohort_year,
	customer_status,
	count(customerkey) AS num_customers,
	sum(count(customerkey)) over(PARTITION BY cohort_year) AS total_customers,
	round(count(customerkey)/sum(count(customerkey)) over(PARTITION BY cohort_year),4) AS status_percentage
FROM churned_customers
GROUP BY
	customer_status, cohort_year
