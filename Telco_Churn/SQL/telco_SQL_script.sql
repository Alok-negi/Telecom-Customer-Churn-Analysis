CREATE table customer_master AS
SELECT
    s.customer_id,
    d.age,
    d.senior_citizen,
    d.married,
    d.dependents,
    d.number_of_dependents,
    s.tenure_months,
    s.contract_type,
    s.monthly_charge,
    s.total_revenue,
    s.payment_method,
    s.internet_type,
    s.unlimited_data,
    s.tech_support,
    l.state,
    l.city,
    l.zip_code,
    p.population,
    st.satisfaction_score,
    st.cltv,
    st.churn_value,
    st.churn_category,
    st.churn_reason
FROM services s
JOIN demographics d ON s.customer_id = d.customer_id
JOIN status st ON s.customer_id = st.customer_id
JOIN location l ON s.customer_id = l.customer_id
LEFT JOIN population p ON l.zip_code = p.zip_code;




#CHURN RATE 
SELECT 
COUNT(*) AS total_customers,
SUM(churn_value) AS churned,
ROUND(SUM(churn_value)/COUNT(*)*100,2) AS churn_rate
FROM customer_master;


#REVENUE AT RISK
SELECT 
SUM(CASE WHEN churn_value=1 THEN cltv ELSE 0 END) AS revenue_at_risk
FROM customer_master;

# High-Value Customer Loss
SELECT
COUNT(*) AS high_value_customers,
SUM(churn_value) AS churned,
ROUND(SUM(churn_value)/COUNT(*)*100,2) AS churn_rate
FROM customer_master
WHERE cltv > 5000;


# Contract Impact
SELECT
contract_type,
COUNT(*) total,
ROUND(SUM(churn_value)/COUNT(*)*100,2) churn_rate
FROM customer_master
GROUP BY contract_type
ORDER BY churn_rate DESC;


#Tenure Impact 
SELECT
CASE
 WHEN tenure_months < 12 THEN '0-1 Year'
 WHEN tenure_months < 36 THEN '1-3 Years'
 ELSE '3+ Years'
END AS tenure_group,
ROUND(SUM(churn_value)/COUNT(*)*100,2) churn_rate
FROM customer_master
GROUP BY tenure_group;


#Tech support effect 
SELECT
tech_support,
ROUND(SUM(churn_value)/COUNT(*)*100,2) churn_rate
FROM customer_master
GROUP BY tech_support;


# satisfaction score
SELECT
satisfaction_score,
COUNT(*) total,
ROUND(SUM(churn_value)/COUNT(*)*100,2) churn_rate
FROM customer_master
GROUP BY satisfaction_score
ORDER BY satisfaction_score;

# revenue leakage
SELECT
contract_type,
ROUND(SUM(CASE WHEN churn_value=1 THEN cltv ELSE 0 END),0) AS revenue_lost
FROM customer_master
GROUP BY contract_type
ORDER BY revenue_lost DESC;


SELECT
city,count(*) as pp,
ROUND(SUM(churn_value)/COUNT(*)*100,2) churn_rate
FROM customer_master
GROUP BY city
having pp>30
ORDER BY churn_rate DESC


SELECT
churn_reason,
COUNT(*) cnt,
ROUND(COUNT(*)/(SELECT SUM(churn_value) FROM customer_master)*100,2) AS percent
FROM customer_master
WHERE churn_value=1
GROUP BY churn_reason
ORDER BY cnt DESC;

#CUSTOMER SEGMENTATION 
SELECT
CASE 
  WHEN cltv > 5000 THEN 'High Value'
  WHEN cltv BETWEEN 3000 AND 5000 THEN 'Medium Value'
  ELSE 'Low Value'
END AS value_segment,

CASE
  WHEN churn_value=1 THEN 'Churned'
  ELSE 'Active'
END AS status,

COUNT(*) customers
FROM customer_master
GROUP BY value_segment, status;




SELECT
churn_reason,COUNT(*) AS CC
FROM customer_master
WHERE 
churn_value=1
AND 
cltv > 5000
group by churn_reason
ORDER BY CC DESC;



SELECT
CASE
 WHEN monthly_charge < 50 THEN 'Low'
 WHEN monthly_charge < 100 THEN 'Medium'
 ELSE 'High'
END AS price_band,

ROUND(SUM(churn_value)/COUNT(*)*100,2) churn_rate
FROM customer_master
GROUP BY price_band;


SELECT
contract_type,
satisfaction_score,
ROUND(SUM(churn_value)/COUNT(*)*100,2) churn_rate
FROM customer_master
GROUP BY contract_type, satisfaction_score
ORDER BY CONTRACT_TYPE,satisfaction_score DESC;


SELECT
internet_type,COUNT(*) AS TOTAL,SUM(CASE WHEN churn_value=1 THEN 1 ELSE 0 END)  AS CHURN ,AVG(churn_value),AVG(satisfaction_score)
FROM customer_master
group by internet_type
ORDER BY TOTAL DESC;






