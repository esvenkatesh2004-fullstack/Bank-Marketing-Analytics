
CREATE OR REPLACE VIEW vw_monthly_campaign_performance AS
SELECT
    `month`,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY `month`;

SELECT * FROM vw_monthly_campaign_performance;

CREATE OR REPLACE VIEW vw_campaign_contact_frequency AS
SELECT
    campaign,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY campaign
ORDER BY campaign;

SELECT * FROM vw_campaign_contact_frequency;


CREATE OR REPLACE VIEW vw_previous_campaign_analysis AS
SELECT
    poutcome,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY poutcome;

