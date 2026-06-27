create database customer_churn_project;

SELECT 
    *
FROM
    telco
LIMIT 10;

SELECT 
    COUNT(*) AS total_customer
FROM
    telco;


SELECT 
    COUNT(*) AS churned_customer
FROM
    telco
WHERE
    `Churn Label` = 'Yes'
LIMIT 1000;


Select
round(
100.0 * sum(case when`Churn Label`='Yes' Then 1 else 0 end)
/ count(*),2
) AS churn_rate
FROM telco;

SELECT
Contract,
COUNT(*) AS total_customers,
SUM(CASE WHEN `Churn Label`='Yes' THEN 1 ELSE 0 END) AS churned,
ROUND(
100.0*SUM(CASE WHEN `Churn Label`='Yes' THEN 1 ELSE 0 END)
/COUNT(*),2
) AS churn_rate
FROM telco
GROUP BY Contract
ORDER BY churn_rate DESC;

SELECT
Gender,
COUNT(*) AS total_customers,
ROUND(
100.0*SUM(CASE WHEN `Churn Label`='Yes' THEN 1 ELSE 0 END)
/COUNT(*),2
) AS churn_rate
FROM telco
GROUP BY Gender;

SELECT
CASE
WHEN `Tenure in Months` <=12 THEN '0-1 Year'
WHEN `Tenure in Months` <=24 THEN '1-2 Years'
WHEN `Tenure in Months` <=48 THEN '2-4 Years'
ELSE '4+ Years'
END AS tenure_group,

COUNT(*) AS customers,

ROUND(
100.0*SUM(CASE WHEN `Churn Label`='Yes' THEN 1 ELSE 0 END)
/COUNT(*),2
) AS churn_rate

FROM telco

GROUP BY tenure_group

ORDER BY churn_rate DESC;


SELECT 
    `Churn Label`,
    ROUND(AVG(`Monthly Charge`), 2) AS avg_monthly_charge
FROM
    telco
GROUP BY `Churn Label`;
