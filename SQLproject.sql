SELECT * FROM transactions;
SELECT * FROM customers;


WITH period_transactions AS(
SELECT ID_client, Id_check, Sum_payment, 
DATE_FORMAT(date_new, '%Y-%m') AS yearlymonth
FROM transactions
WHERE date_new BETWEEN '2015-06-01' AND '2016-06-01'
),

client_stats AS (
SELECT ID_client, COUNT(DISTINCT yearlymonth) AS active_months,
COUNT(ID_check) AS total_operations,
SUM(Sum_payment) AS total_sum,
AVG(Sum_payment) AS avg_check
FROM period_transactions
GROUP BY ID_client
)

SELECT ID_client, total_operations AS count_operations,
 ROUND(avg_check,2) AS avg_check,
 ROUND(total_sum / active_months, 2) AS avg_permonth,
 active_months
 FROM client_stats
 WHERE active_months = 12
 ORDER BY ID_client;
 

SELECT ID_client, DATE_FORMAT(date_new, '%Y-%m') AS month_s,
ROUND(AVG(Sum_payment), 2) AS avg_num
FROM transactions
WHERE date_new BETWEEN '2015-06-01' AND '2016-06-01'
GROUP BY ID_client, month_s
ORDER BY month_s;

SELECT DATE_FORMAT(date_new, '%Y-%m') AS month_s,
COUNT(ID_check) AS count_check
FROM transactions
WHERE date_new BETWEEN '2015-06-01' AND '2016-06-01'
GROUP BY month_s
ORDER BY month_s;

SELECT DATE_FORMAT(date_new, '%Y-%m') AS month_s,
COUNT(DISTINCT ID_client) AS client_unique
FROM transactions
WHERE date_new BETWEEN '2015-06-01' AND '2016-06-01'
GROUP BY month_s
ORDER BY month_s;

SELECT DATE_FORMAT(t.date_new, '%Y-%m') AS month_s,
COALESCE(c.gender, 'NA') as gender,
COUNT(t.Id_check),
ROUND(COUNT(t.Id_check) * 100 / SUM(COUNT(t.Id_check)) OVER(PARTITION BY
DATE_FORMAT(t.date_new, '%Y-%m')), 2),
ROUND(SUM(t.Sum_payment) * 100 / SUM(SUM(t.Sum_payment)) OVER(PARTITION BY
DATE_FORMAT(t.date_new, '%Y-%m')), 2)
FROM transactions t
LEFT JOIN customers c ON t.ID_client = c.Id_client
WHERE date_new BETWEEN '2015-06-01' AND '2016-06-01'
GROUP BY month_s, gender
ORDER BY month_s, gender;


SELECT
CASE 
WHEN c.age IS NULL THEN 'NA'
WHEN c.age BETWEEN 0 AND 9 THEN '0-9'
WHEN c.age BETWEEN 10 AND 19 THEN '10-19'
WHEN c.age BETWEEN 20 AND 29 THEN '20-29'
WHEN c.age BETWEEN 30 AND 39 THEN '30-39'
WHEN c.age BETWEEN 40 AND 49 THEN '40-49'
WHEN c.age BETWEEN 50 AND 59 THEN '50-59'
WHEN c.age BETWEEN 60 AND 69 THEN '60-69'
ELSE  '+70'
END AS age_group,
COUNT(t.Id_check) AS check_sum,
ROUND(SUM(t.Sum_payment), 2)
FROM transactions t
JOIN customers c on t.ID_client = c.Id_client
GROUP BY age_group
ORDER BY age_group;














