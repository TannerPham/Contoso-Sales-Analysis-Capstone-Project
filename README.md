# Contoso Sales Analysis Capstone Project

## Overview
This capstone project focuses on customer segmentation, cohort analysis, and retention analysis to uncover revenue drivers and customer churning patterns.

Also, it also helps me cement new SQL knowledge that I have learned, which includes Window Functions, Query Optimization and VS Code for project documentation

## Business Questions
1. **Customer Segmentation**: Who are our most valuable customers?
2. **Cohort Analysis**: How do different customer groups generate revenue?
3. **Retention Analysis**: Who hasn't purchased recently?

## Analysis Approach

### 1. Customer Segmentation Analysis
- Categorized customers based on total lifetime value (LTV)  
- Assigned customers to High, Mid, and Low-value segments  
- Calculated key metrics: total revenue

🧠 Query: [1_customer_segmentation.sql](/1_customer_segmentation.sql)

**📈 Visualization:**
![image_name](/images/1_customer_segmentation.png)

📊 **Key Findings:**
- High-value segment (top 25% of customers) drives 66% of revenue ($135.4M)
- Mid-value segment (50% of customers in the middle) generates 32% of revenue ($66.6M)
- Low-value segment (bottom 25% of customers) accounts for 2% of revenue ($4.3M)

💡 **Business Insights**
- High-value Segment (66% revenue): Offer premium membership program to these 12,372 VIP customers, dedicated customer service for this segment is required.
- Mid-value Segment (32% revenue): Create upgrade paths through personalized promotions to move up as many customers as possible to the High-value segment which potentially increase our revenue.
- Low-value (2% revenue): Design re-engagement plans and price-centered promotions to incentivize these customers to purchase more frequently and with higher order value


### 2. Cohort Analysis
- Tracked revenue and customer count per cohorts
- Cohorts were grouped by year of first purchase
- Analyzed customer retention at a cohort level


🧠 Query: [2_cohort_analysis.sql](/2_cohort_analysis.sql)


**📈 Visualization:**
![Cohort Analysis](/images/2_cohort_analysis.png)

📊 **Key Findings:**
- Revenue per customer shows an alarming decreasing trend over time  
- 2022–2024 cohorts are consistently performing worse than earlier cohorts

- Although net revenue is increasing, this is likely due to a larger customer base, which is not reflective of customer value

💡 **Business Insights**
- Value extracted from customers is decreasing over time and needs further investigation.  
- In 2023 we saw a drop in number of customers acquired, which is concerning.  
- With both lowering LTV and decreasing customer acquisition, the company is facing a potential revenue decline.


{Repeat for each analysis approach}
### 3. Customer Retention
- Identified customers at risk of churning  
- Analyzed last purchase patterns  
- Calculated customer-specific metrics


🧠 Query: [3_retention_analysis.sql](/3_retention_analysis.sql)


**📈 Visualization:**
![Cohort Analysis](/images/3_retention_analysis.png)

📊 **Key Findings:**

- Cohort churn stabilizes at ~90% after 2–3 years, indicating a predictable long-term retention pattern.  
- Retention rates are consistently low (8–10%) across all cohorts, suggesting retention issues are systemic rather than specific to certain years.  
- Newer cohorts (2022–2023) show similar churn trajectories, signaling that without intervention, future cohorts will follow the same pattern.


💡 **Business Insights**

- Strengthen early engagement strategies to target the first 1–2 years with onboarding incentives, loyalty rewards, and personalized offers to improve long-term retention.  
- Re-engage high-value churned customers by focusing on targeted win-back campaigns rather than broad retention efforts, as reactivating valuable users may yield higher ROI.  
- Predict & preempt churn risk and use customer-specific warning indicators to intervene with at-risk users before they lapse

## Strategic Recommendation


### 1. VIP Loyalty & Premium Programs

- Develop exclusive membership tiers for high-value customers (e.g., priority support, premium rewards, early access to products).

- This strengthens relationships with the 12,372 VIP customers who already drive most of the revenue, ensuring they remain engaged and loyal.

### 2.Personalized Growth Path for Mid-Value Customers

- Use targeted promotions, upselling, and personalized product recommendations to encourage mid-value customers to increase spending.

- Moving even a fraction of this segment into the high-value tier could significantly boost overall revenue.

### 3.Retention-Focused Early Engagement

- Implement onboarding incentives, loyalty rewards, and personalized offers within the first 1–2 years of customer lifecycle.

- Combine predictive churn models with proactive win-back campaigns to re-engage at-risk customers before they lapse.

- Prioritize high-value churned customers for reactivation, as they offer the highest ROI.

*These recommendations are created by AI*