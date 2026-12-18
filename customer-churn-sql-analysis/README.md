# Customer Churn & Subscription Retention Analysis (MySQL)

An end-to-end **SQL analytics project** built in **MySQL 8.0+ / MySQL Workbench** to investigate customer churn drivers, quantify revenue at risk, and identify high-value at-risk segments across subscription plans.

---

## Business Problem
Subscription businesses lose recurring revenue when customers cancel early or encounter unresolved service friction. This project uses SQL to answer four core stakeholder questions:
1. What is the overall **churn rate** and **total revenue lost**?
2. Which **subscription tiers** and **contract lengths** experience the highest turnover?
3. How strongly do **support call volume** and **payment delays** correlate with churn?
4. Which **tenure cohorts** account for the largest share of all cancellations?

---

## Dataset
* **Source:** Kaggle — *Customer Churn Dataset* (`customer_churn_dataset-training-master.csv` / testing subset)
* **Records Analyzed:** [Insert row count, e.g., 64,374] customers
* **Key Fields:** `customer_id`, `age`, `gender`, `tenure_months`, `usage_frequency`, `support_calls`, `payment_delay_days`, `subscription_type`, `contract_length`, `total_spend`, `last_interaction_days`, `churn`

---

## Tools & SQL Techniques Used
* **Database:** MySQL Server 8.0+ / MySQL Workbench
* **Data Quality & Validation:** `COUNT(*)`, `COUNT(DISTINCT)`, `NULL` checks, `MIN`/`MAX` range checks
* **SQL Concepts:**
  * Common Table Expressions (`CTEs`)
  * Conditional Aggregation (`CASE WHEN`)
  * Window Functions (`DENSE_RANK() OVER (PARTITION BY ...)`, `SUM() OVER ()`)
  * Multi-dimensional `GROUP BY` and sorting

---

## Key Findings *(Update with your query outputs)*
* **Overall Churn & Revenue Impact:** **[X]%** overall churn rate (**[X]** churned customers), representing **$[X]** (**[X]%** of total spend) in lost revenue.
* **Highest-Risk Plan:** **[Subscription Type] — [Contract Length]** experienced the highest churn rate at **[X]%**.
* **Service & Payment Friction:** Customers with **5+ support calls** and **15+ days payment delay** churned at **[X]%**, compared to **[X]%** for low-friction, on-time payers.
* **Critical Tenure Window:** The **[X–Y Months]** cohort accounted for **[X]%** of all customer exits.

---

## Business Recommendations
1. **Trigger Proactive Outreach at 3+ Support Calls:** Escalate accounts crossing 3 support tickets in a billing cycle to a retention specialist before they hit the high-friction churn threshold.
2. **Incentivize Longer-Term Contracts:** Offer small annual-plan discounts to high-value monthly subscribers in their first 6–12 months to stabilize retention.
3. **Automate Payment-Delay Reminders:** Deploy gentle billing alerts before accounts reach 15 days overdue to prevent involuntary churn.

---

## Repository Structure
```text
customer-churn-sql-analysis/
├── customer_churn_analysis.sql   # Table DDL, data validation, and 5 analytical queries
└── README.md                     # Project overview, findings, and recommendations