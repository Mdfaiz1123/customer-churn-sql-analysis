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

## Key Findings
* **Data Quality & Scope (Validation Query):** Validated **64,374** customer records (**64,374** unique IDs) spanning a tenure range of **1–60 months**, with **0** null spend entries and **0** null churn flags, confirming a clean baseline for analysis.
* **Overall Churn & Revenue Impact (Query 1):** Recorded an overall churn rate of **47.37%** (**30,493** churned customers), representing **15,836,117.00** (**45.47%** of total spend) in lost revenue.
* **Plan & Contract Risk (Query 2):** **Monthly** contracts had the highest churn across all subscription tiers—led by **Basic — Monthly** at **52.11%** (**3,842** exits; **550.38** avg spend), followed by **Standard — Monthly** (**51.85%**) and **Premium — Monthly** (**50.87%**)—while **Premium — Quarterly** showed the lowest churn at **42.70%**.
* **Service & Payment Friction Drivers (Query 3):** Customers in the **High Friction (5+ Calls) / Severe Delay (15+ Days)** tier churned at **84.12%** (**26,604** customers; **12,077,173.00** in lost revenue), compared to **2.78%** for **Low (0–1 Calls) / Minor Delay (1–14 Days)** and **5.25%** for **Low (0–1 Calls) / On Time** payers.
* **High-Value Churned Accounts (Query 4):** Using `DENSE_RANK()`, isolated the highest-spend churned accounts per subscription tier (peaking at **1,000.00** in total spend for rank `1` accounts across **Basic**, including IDs `49372`, `45254`, `34224`, `36139`, and `41` with **5–10** support calls), creating a prioritized outreach list for retention teams.
* **Critical Tenure Cohort (Query 5):** Long-tenure **25+ Months** customers posted the highest churn rate at **55.91%** (**23,331** of **41,727**) and drove **76.51%** of all customer exits, followed by **13–24 Months** (**11.63%** share; **31.42%** churn), **0–6 Months** (**6.38%** share; **34.06%** churn), and **7–12 Months** (**5.48%** share; **29.58%** churn).
```[cite: 3, 4, 5, 6, 7, 8, 9, 10, 11]

### Quick Note on Result 11 (Query 4)
Because `DENSE_RANK()` assigns the same rank to tied `total_spend` values (for example, multiple customers spent `1000.00` or `999.00`), your query returned more than 10 rows per subscription tier—that is expected behavior and shows you understood how `DENSE_RANK()` handles ties in an interview. If you ever want strictly 10 rows per tier, you can mention `ROW_NUMBER()` as an alternative.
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
