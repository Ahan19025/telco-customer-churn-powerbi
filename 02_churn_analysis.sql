USE telco_churn_db;

-- 1. Overall Churn Rate & Monthly Revenue at Risk
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END),
        2
    ) AS monthly_revenue_lost
FROM telco_churn;

-- 2. Churn Rate & Lost Revenue by Contract Type
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END),
        2
    ) AS monthly_revenue_lost
FROM telco_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- 3. Churn Rate by Tenure Cohort (Customer Lifecycle)
SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 Months (New)'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 Months (Growing)'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 Months (Established)'
        ELSE '49+ Months (Loyal)'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn
GROUP BY tenure_group
ORDER BY churn_rate_pct DESC;

-- 4. High-Risk Segment Combination using a CTE
WITH segment_stats AS (
    SELECT
        InternetService,
        PaymentMethod,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
        ROUND(
            SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END),
            2
        ) AS monthly_revenue_lost
    FROM telco_churn
    GROUP BY InternetService, PaymentMethod
)
SELECT
    InternetService,
    PaymentMethod,
    total_customers,
    churned_customers,
    ROUND(churned_customers * 100.0 / total_customers, 2) AS churn_rate_pct,
    monthly_revenue_lost
FROM segment_stats
WHERE total_customers >= 100
ORDER BY churn_rate_pct DESC;

-- 5. Top 3 Highest-Value Churned Customers per Contract (Window Function)
WITH ranked_churn AS (
    SELECT
        customerID,
        Contract,
        tenure,
        MonthlyCharges,
        TotalCharges,
        ROW_NUMBER() OVER (
            PARTITION BY Contract
            ORDER BY MonthlyCharges DESC, TotalCharges DESC
        ) AS revenue_rank
    FROM telco_churn
    WHERE Churn = 'Yes'
)
SELECT
    Contract,
    revenue_rank,
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges
FROM ranked_churn
WHERE revenue_rank <= 3
ORDER BY Contract, revenue_rank;