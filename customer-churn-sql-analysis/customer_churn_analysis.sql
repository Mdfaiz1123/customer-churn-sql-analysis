CREATE DATABASE churn_analytics;
USE churn_analytics;

CREATE TABLE customer_churn (
    customer_id INT PRIMARY KEY,
    age INT,
    gender VARCHAR(10),
    tenure_months INT,
    usage_frequency INT,
    support_calls INT,
    payment_delay_days INT,
    subscription_type VARCHAR(20),
    contract_length VARCHAR(20),
    total_spend DECIMAL(10, 2),
    last_interaction_days INT,
    churn TINYINT CHECK (churn IN (0, 1))
);

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(CASE WHEN total_spend IS NULL THEN 1 ELSE 0 END) AS null_spend,
    SUM(CASE WHEN churn IS NULL THEN 1 ELSE 0 END) AS null_churn,
    MIN(tenure_months) AS min_tenure,
    MAX(tenure_months) AS max_tenure
FROM customer_churn;

-- Overall Churn Rate & Revenue Lost --
SELECT
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn = 1 THEN total_spend ELSE 0 END), 2) AS revenue_lost,
    ROUND(
        SUM(CASE WHEN churn = 1 THEN total_spend ELSE 0 END) * 100.0
        / SUM(total_spend),
        2
    ) AS pct_revenue_lost
FROM customer_churn;

-- Churn by Subscription Type & Contract Length --
SELECT
    subscription_type,
    contract_length,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(total_spend), 2) AS avg_spend
FROM customer_churn
GROUP BY subscription_type, contract_length
ORDER BY churn_rate_pct DESC;

-- Support Friction & Payment Delay Risk Matrix (CTE + CASE WHEN) --
WITH risk_buckets AS (
    SELECT
        customer_id,
        churn,
        total_spend,
        CASE
            WHEN support_calls >= 5 THEN 'High Friction (5+ Calls)'
            WHEN support_calls BETWEEN 2 AND 4 THEN 'Moderate (2-4 Calls)'
            ELSE 'Low (0-1 Calls)'
        END AS support_tier,
        CASE
            WHEN payment_delay_days >= 15 THEN 'Severe Delay (15+ Days)'
            WHEN payment_delay_days BETWEEN 1 AND 14 THEN 'Minor Delay (1-14 Days)'
            ELSE 'On Time'
        END AS payment_tier
    FROM customer_churn
)
SELECT
    support_tier,
    payment_tier,
    COUNT(*) AS customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN churn = 1 THEN total_spend ELSE 0 END), 2) AS lost_revenue
FROM risk_buckets
GROUP BY support_tier, payment_tier
ORDER BY churn_rate_pct DESC;

-- Top 10 Highest-Value Churned Customers per Plan (Window Function) --
WITH ranked_churners AS (
    SELECT
        customer_id,
        subscription_type,
        contract_length,
        tenure_months,
        total_spend,
        support_calls,
        DENSE_RANK() OVER (
            PARTITION BY subscription_type
            ORDER BY total_spend DESC
        ) AS spend_rank
    FROM customer_churn
    WHERE churn = 1
)
SELECT *
FROM ranked_churners
WHERE spend_rank <= 10
ORDER BY subscription_type, spend_rank;

-- Tenure Cohort Churn Share (SUM() OVER ()) --
WITH tenure_groups AS (
    SELECT
        CASE
            WHEN tenure_months <= 6 THEN '0-6 Months'
            WHEN tenure_months <= 12 THEN '7-12 Months'
            WHEN tenure_months <= 24 THEN '13-24 Months'
            ELSE '25+ Months'
        END AS tenure_cohort,
        churn
    FROM customer_churn
)
SELECT
    tenure_cohort,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS cohort_churn_rate_pct,
    ROUND(
        SUM(churn) * 100.0 / SUM(SUM(churn)) OVER (),
        2
    ) AS share_of_all_churn_pct
FROM tenure_groups
GROUP BY tenure_cohort
ORDER BY share_of_all_churn_pct DESC;