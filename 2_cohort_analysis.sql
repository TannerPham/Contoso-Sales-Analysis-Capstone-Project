SELECT 
	ca.cohort_year, 
	count(DISTINCT ca.customerkey) AS total_customers,
	sum(ca.total_net_revenue) AS total_revenue,
	sum(ca.total_net_revenue)/ count(DISTINCT ca.customerkey) AS revenue_per_customer
FROM
	cohort_analysis ca
WHERE
	orderdate = first_purchase_date
GROUP BY
	ca.cohort_year