use bank;
select * from account;
select * from card;
select * from ditrict;
select * from loan;
select * from card;
select * from client;
select * from `order`;
select * from trans;
/*query 1*/
select client_id from client WHERE district_id = 1 LIMIT 5;
/*query 2*/
select client_id from client where district_id = 72 order by client_id desc limit 1;
/*query 3*/
select amount from loan order by amount asc limit 3;
/*query 4*/
select distinct status from loan order by status asc;
/*query 5*/
select loan_id from loan order by payments desc limit 1;
/*query 6*/
select account_id, amount from loan order by account_id asc limit 5;
/*query 7*/
select account_id from loan where duration = 60 order by amount asc;
/*query 8*/
select distinct k_symbol from `order`; 
/*query 9*/
select order_id from `order` where account_id = 34;
/*query 10*/
select account_id from `order` where order_id >= 29540 and order_id <= 29560;
/*query 11*/
select sum(amount) from `order` where account_to = 30067122; 
/*query 12*/
select trans_id, date, type, amount from trans where account_id = 793 order by date desc limit 10;
/*query 13*/
select district_id, count(client_id) from client where district_id < 10 group by district_id order by district_id asc; 
/*query 14*/
select `type`, count(card_id) from card group by `type` order by count(card_id) desc;
/*query 15*/
select account_id, sum(amount) from loan group by account_id order by sum(amount) desc limit 10;
/*query 16*/
select date, count(loan_id) from loan where date < 930907 group by date order by date desc;
/*query 17*/
select date, duration, count(loan_id)
from loan 
where date >= 971201 and date <= 971231 
group by date, duration 
order by date asc, duration asc;
/*query 18*/
select account_id, type, sum(amount) as total_amount 
from trans
where account_id = 396
group by type
order by type asc
