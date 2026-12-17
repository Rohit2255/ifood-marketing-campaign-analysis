-- Run against data/processed/campaigns.db, table: customers (cleaned data)

-- 1. Conversion rate of each campaign
SELECT 'Campaign 1' AS campaign, COUNT(*) AS contacted, SUM(AcceptedCmp1) AS conversions,
       ROUND(1.0 * SUM(AcceptedCmp1) / COUNT(*), 6) AS conversion_rate FROM customers
UNION ALL
SELECT 'Campaign 2', COUNT(*), SUM(AcceptedCmp2), ROUND(1.0 * SUM(AcceptedCmp2) / COUNT(*), 6) FROM customers
UNION ALL
SELECT 'Campaign 3', COUNT(*), SUM(AcceptedCmp3), ROUND(1.0 * SUM(AcceptedCmp3) / COUNT(*), 6) FROM customers
UNION ALL
SELECT 'Campaign 4', COUNT(*), SUM(AcceptedCmp4), ROUND(1.0 * SUM(AcceptedCmp4) / COUNT(*), 6) FROM customers
UNION ALL
SELECT 'Campaign 5', COUNT(*), SUM(AcceptedCmp5), ROUND(1.0 * SUM(AcceptedCmp5) / COUNT(*), 6) FROM customers
UNION ALL
SELECT 'Campaign 6', COUNT(*), SUM(Response), ROUND(1.0 * SUM(Response) / COUNT(*), 6) FROM customers;

-- 2. Conversion rate of each segment (campaign 6)
SELECT 'AgeBand' AS dimension, AgeBand AS segment, COUNT(*) AS size, SUM(Response) AS conversions, ROUND(1.0 * SUM(Response) / COUNT(*), 6) AS conversion_rate FROM customers GROUP BY AgeBand
UNION ALL
SELECT 'IncomeQ' AS dimension, IncomeQ AS segment, COUNT(*) AS size, SUM(Response) AS conversions, ROUND(1.0 * SUM(Response) / COUNT(*), 6) AS conversion_rate FROM customers GROUP BY IncomeQ
UNION ALL
SELECT 'Education' AS dimension, Education AS segment, COUNT(*) AS size, SUM(Response) AS conversions, ROUND(1.0 * SUM(Response) / COUNT(*), 6) AS conversion_rate FROM customers GROUP BY Education
UNION ALL
SELECT 'Marital_Status' AS dimension, Marital_Status AS segment, COUNT(*) AS size, SUM(Response) AS conversions, ROUND(1.0 * SUM(Response) / COUNT(*), 6) AS conversion_rate FROM customers GROUP BY Marital_Status
UNION ALL
SELECT 'Children' AS dimension, Children AS segment, COUNT(*) AS size, SUM(Response) AS conversions, ROUND(1.0 * SUM(Response) / COUNT(*), 6) AS conversion_rate FROM customers GROUP BY Children
UNION ALL
SELECT 'TenureBand' AS dimension, TenureBand AS segment, COUNT(*) AS size, SUM(Response) AS conversions, ROUND(1.0 * SUM(Response) / COUNT(*), 6) AS conversion_rate FROM customers GROUP BY TenureBand
UNION ALL
SELECT 'IncomeQ_x_Children' AS dimension, IncomeQ_x_Children AS segment, COUNT(*) AS size, SUM(Response) AS conversions, ROUND(1.0 * SUM(Response) / COUNT(*), 6) AS conversion_rate FROM customers GROUP BY IncomeQ_x_Children
ORDER BY dimension, segment;

-- 3. Profit of campaign 6
SELECT COUNT(*) AS customers_contacted,
       SUM(Response) AS conversions,
       SUM(Response * Z_Revenue) AS revenue,
       SUM(Z_CostContact) AS cost,
       SUM(Response * Z_Revenue) - SUM(Z_CostContact) AS profit
FROM customers;

