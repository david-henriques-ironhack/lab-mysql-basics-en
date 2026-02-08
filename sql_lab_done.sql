USE bank;

SELECT * FROM district; 
# assignment not clear

SELECT client_id 
FROM client 
WHERE district_id = 72 
ORDER BY client_id DESC
LIMIT 1;

SELECT amount FROM loan ORDER BY amount LIMIT 3;

SELECT DISTINCT status FROM loan ORDER BY status;

SELECT loan_id FROM loan ORDER BY payments DESC LIMIT 1;

SELECT account_id, amount FROM loan ORDER BY account_id LIMIT 5;

SELECT DISTINCT k_symbol FROM `order` WHERE k_symbol <> " " ORDER BY k_symbol;

SELECT order_id FROM `order` WHERE account_id = 34;

SELECT DISTINCT account_id FROM `order` WHERE order_id BETWEEN 29540 AND 29560;

SELECT amount FROM `order` WHERE account_to = 30067122;

SELECT trans_id, date, type, amount FROM trans WHERE account_id = 793 ORDER BY date DESC LIMIT 10;

SELECT district_id, COUNT(client_id) AS count_client_id 
FROM client 
WHERE district_id < 10 
GROUP BY district_id 
ORDER BY district_id;

SELECT type, COUNT(card_id) FROM card GROUP BY type;

SELECT date, COUNT(loan_id) AS loans_count 
FROM loan 
WHERE date < 930907
GROUP BY date
ORDER BY date DESC;

SELECT date, duration, COUNT(loan_id) AS load_id_count 
FROM loan 
WHERE date LIKE '9712%' 
GROUP BY date, duration 
ORDER BY date, duration;

SELECT type, SUM(amount) as total_amount
FROM trans
WHERE account_id = 396
GROUP BY type;
