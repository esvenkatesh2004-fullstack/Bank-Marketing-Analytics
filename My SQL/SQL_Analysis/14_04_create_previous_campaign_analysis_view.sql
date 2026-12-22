USE bank_marketing_analytics;

CREATE VIEW vw_campaign_summary AS
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS conversion_rate
FROM bank_customers;

SELECT * FROM vw_campaign_summary; 
CREATE VIEW vw_customer_segmentation AS
SELECT
    job,
    marital,
    education,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS conversion_rate
FROM bank_customers
GROUP BY job, marital, education;
SELECT * FROM vw_customer_segmentation;

CREATE VIEW vw_campaign_performance AS
SELECT
    month,
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS conversion_rate,
    ROUND(AVG(duration), 2) AS avg_call_duration,
    ROUND(AVG(campaign), 2) AS avg_campaign_contacts
FROM bank_customers
GROUP BY month, contact;

SELECT * FROM vw_campaign_performance;

CREATE VIEW vw_previous_campaign_analysis AS
SELECT
    poutcome,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS conversion_rate,
    ROUND(AVG(previous), 2) AS avg_previous_contacts
FROM bank_customers
GROUP BY poutcome;
SELECT * FROM vw_previous_campaign_analysis;  
