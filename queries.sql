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

