USE bank_marketing_analytics;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `bank_marketing_analytics`.`vw_call_duration_analysis` AS select (case when (`bank_marketing_analytics`.`bank_customers`.`duration` <= 100) then 'Short Call' when (`bank_marketing_analytics`.`bank_customers`.`duration` <= 300) then 'Medium Call' else 'Long Call' end) AS `call_category`,count(0) AS `total_customers`,sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'yes') then 1 else 0 end)) AS `subscribed`,sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'no') then 1 else 0 end)) AS `not_subscribed`,round(((sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'yes') then 1 else 0 end)) * 100.0) / count(0)),2) AS `conversion_rate` from `bank_marketing_analytics`.`bank_customers` group by `call_category`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `bank_marketing_analytics`.`vw_campaign_performance` AS select `bank_marketing_analytics`.`bank_customers`.`month` AS `month`,`bank_marketing_analytics`.`bank_customers`.`contact` AS `contact`,count(0) AS `total_customers`,sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'yes') then 1 else 0 end)) AS `subscribed`,sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'no') then 1 else 0 end)) AS `not_subscribed`,round(((sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'yes') then 1 else 0 end)) * 100.0) / count(0)),2) AS `conversion_rate`,round(avg(`bank_marketing_analytics`.`bank_customers`.`duration`),2) AS `avg_call_duration`,round(avg(`bank_marketing_analytics`.`bank_customers`.`campaign`),2) AS `avg_campaign_contacts` from `bank_marketing_analytics`.`bank_customers` group by `bank_marketing_analytics`.`bank_customers`.`month`,`bank_marketing_analytics`.`bank_customers`.`contact`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `bank_marketing_analytics`.`vw_campaign_summary` AS select count(0) AS `total_customers`,sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'yes') then 1 else 0 end)) AS `subscribed`,sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'no') then 1 else 0 end)) AS `not_subscribed`,round(((sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'yes') then 1 else 0 end)) * 100.0) / count(0)),2) AS `conversion_rate` from `bank_marketing_analytics`.`bank_customers`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `bank_marketing_analytics`.`vw_customer_segmentation` AS select `bank_marketing_analytics`.`bank_customers`.`job` AS `job`,`bank_marketing_analytics`.`bank_customers`.`marital` AS `marital`,`bank_marketing_analytics`.`bank_customers`.`education` AS `education`,count(0) AS `total_customers`,sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'yes') then 1 else 0 end)) AS `subscribed`,sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'no') then 1 else 0 end)) AS `not_subscribed`,round(((sum((case when (`bank_marketing_analytics`.`bank_customers`.`y` = 'yes') then 1 else 0 end)) * 100.0) / count(0)),2) AS `conversion_rate` from `bank_marketing_analytics`.`bank_customers` group by `bank_marketing_analytics`.`bank_customers`.`job`,`bank_marketing_analytics`.`bank_customers`.`marital`,`bank_marketing_analytics`.`bank_customers`.`education`;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_campaign_contact_frequency` AS
SELECT
    campaign,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY campaign
ORDER BY campaign;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_credit_default_analysis` AS
SELECT
    `default` AS credit_default,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY `default`;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_customer_age_group_analysis` AS
SELECT
    CASE
        WHEN age < 25 THEN 'Below 25'
        WHEN age BETWEEN 25 AND 35 THEN '25-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE 'Above 55'
    END AS age_group,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY age_group;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_customer_balance_analysis` AS
SELECT
    CASE
        WHEN balance < 0 THEN 'Negative Balance'
        WHEN balance = 0 THEN 'Zero Balance'
        WHEN balance <= 1000 THEN 'Low Balance'
        WHEN balance <= 5000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END AS balance_category,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY balance_category;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_customer_education_analysis` AS
SELECT
    education,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY education
ORDER BY total_customers DESC;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_housing_loan_analysis` AS
SELECT
    housing,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY housing;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_customer_job_analysis` AS
SELECT
    job,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY job
ORDER BY total_customers DESC;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_personal_loan_analysis` AS
SELECT
    loan,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY loan;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_customer_marital_analysis` AS
SELECT
    marital,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY marital
ORDER BY total_customers DESC;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_monthly_campaign_performance` AS
SELECT
    `month`,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY `month`;
CREATE ALGORITHM=UNDEFINED
DEFINER=`root`@`localhost`
SQL SECURITY DEFINER
VIEW `vw_previous_campaign_analysis` AS
SELECT
    poutcome,
    COUNT(0) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribed,
    SUM(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS not_subscribed,
    ROUND(
        (SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(0),
        2
    ) AS conversion_rate
FROM bank_customers
GROUP BY poutcome;