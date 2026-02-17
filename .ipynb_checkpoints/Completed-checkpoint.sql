-- QUERY 1:
USE bank;
SELECT client_id
FROM client
WHERE district_id = 1
LIMIT 5;
-- QUERY 2
SELECT client_id 
FROM client 
WHERE district_id = 72 
ORDER BY client_id DESC 
LIMIT 1;
-- QUERY 3
SELECT amount
FROM loan
ORDER BY amount ASC
LIMIT 3;
-- QUERY 4
SELECT DISTINCT status
FROM loan
ORDER BY status ASC;
-- QUERY 5
SELECT loan_id
FROM loan 
-- Highest payment 1, 
ORDER BY payments DESC
LIMIT 1;
-- QUERY 6
SELECT  account_id, amount
FROM loan
-- Lowes 5 account_ids
ORDER BY account_id ASC
LIMIT 5;
-- QUERY 7
SELECT account_id
FROM loan 
WHERE duration = 60
-- Lowest amount
ORDER BY amount
LIMIT 6;
-- QUERY 8 What are the unique values of k_symbol in the order table?
SELECT * FROM `order`;
SELECT DISTINCT k_symbol
FROM `order`
WHERE k_symbol != ''
-- Ordenar analfabéticamente
ORDER BY k_symbol ASC;
-- QUERY 9 In the order table, what are the order_ids of the client with the account_id 34?
SELECT order_id
FROM `order`
WHERE account_id = 34;
-- QUERY 10  In the order table, which account_ids were responsible for orders between order_id 29540 and order_id 29560 (inclusive)?
SELECT DISTINCT account_id
FROM `order`
WHERE account_id  BETWEEN 29540 AND 29560 ;
-- QUARY 11
SELECT amount
FROM `order`
WHERE  account_to = 30067122;
-- QUARY 12 
SELECT  trans_id, date, type, amount
FROM trans
WHERE account_id = 793
ORDER BY date DESC
LIMIT 10;
-- QUARY  13
SELECT district_id, COUNT(client_id)
FROM client
WHERE district_id < 10
GROUP BY district_id
ORDER BY district_id ASC;
-- QUARY 14 In the card table, how many cards exist for each type? Rank the result starting with the most frequent type.
SELECT type, COUNT(card_id)
FROM card
GROUP BY type
ORDER BY COUNT(card_id) DESC;
-- QUARY 15 
SELECT account_id, SUM(amount)
FROM loan 
GROUP BY account_id
ORDER BY SUM(amount) DESC
LIMIT 10;
-- QUARY 16 In the loan table, retrieve the number of loans issued for each day, before (excl) 930907, ordered by date in descending order.
SELECT date, COUNT(loan_id)
FROM loan
WHERE date < 930907
GROUP BY date
ORDER BY date DESC;
-- QUARY 17. In the loan table, for each day in December 1997, count the number of loans issued for each unique loan duration, ordered by date and duration, both in ascending order. You can ignore days without any loans in your output.
SELECT date, duration, COUNT(loan_id)
FROM loan
WHERE date BETWEEN 971201 AND 971231
GROUP BY date, duration
ORDER BY date ASC, duration ASC;

-- QUARY 18 
SELECT account_id, type, SUM(amount) AS total_amount
FROM trans
WHERE account_id = 396
GROUP BY type 
ORDER BY type ASC;







