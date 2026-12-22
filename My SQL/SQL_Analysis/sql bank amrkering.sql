USE bank_marketing_analytics;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_id) AS unique_records,
    COUNT(*) - COUNT(DISTINCT customer_id) AS duplicate_ids
FROM bank_customers;
SELECT
    SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN job IS NULL THEN 1 ELSE 0 END) AS missing_job,
    SUM(CASE WHEN education IS NULL THEN 1 ELSE 0 END) AS missing_education,
    SUM(CASE WHEN balance IS NULL THEN 1 ELSE 0 END) AS missing_balance,
    SUM(CASE WHEN contact IS NULL THEN 1 ELSE 0 END) AS missing_contact,
    SUM(CASE WHEN poutcome IS NULL THEN 1 ELSE 0 END) AS missing_poutcome,
    SUM(CASE WHEN y IS NULL THEN 1 ELSE 0 END) AS missing_target
FROM bank_customers;


SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS conversion_rate
FROM bank_customers;
SELECT
    job,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS conversion_rate
FROM bank_customers
GROUP BY job
ORDER BY conversion_rate DESC;
