-- ============================================================
-- Project     : Bank Customer Churn Analysis
-- Author      : Payal Bhosale
-- LinkedIn    : https://www.linkedin.com/in/payal-bhosale-1107a8418
-- Tool        : MySQL
-- Description : SQL analysis of why bank customers churn
--               (by country, gender, age, activity, products,
--               balance, tenure, credit score).
-- ============================================================


-- ============================================================
-- 1. Database and table setup
-- ============================================================
CREATE DATABASE bank_churn;
USE bank_churn;
CREATE TABLE customer (
    CustomerId      INT PRIMARY KEY,
    Surname         VARCHAR(50),
    CreditScore     INT,
    Geography       VARCHAR(20),
    Gender          VARCHAR(10),
    Age             INT,
    Tenure          INT,
    EstimatedSalary DECIMAL(12,2)
);
CREATE TABLE account (
    CustomerId      INT PRIMARY KEY,
    Balance         DECIMAL(12,2),
    NumOfProducts   INT,
    IsActiveMember  TINYINT,
    Exited          TINYINT,
    HasCrCard       TINYINT
);


-- ============================================================
-- 2. View data
-- ============================================================
select * from customer;
select * from account;


-- ============================================================
-- 3. Data quality check: duplicate customer IDs
-- ============================================================
select customerid,count(*) as duplicate_values
from customer
group by customerid
having count(*)>1;


-- ============================================================
-- Q1) What is the overall churn rate?
-- ============================================================
select count(*) as Total_customers,
    sum(exited) as churn_customers,
    round(sum(exited)/count(*)*100,2) as churn_rate
from account;

-- Insight: The churn rate is 20.37% (2037 customers left the bank).


-- ============================================================
-- Q2) Which country (Geography) has the highest churn?
-- ============================================================
select c.geography,count(*) as Total_customers,
    sum(a.exited) as churn_customers,
    round(sum(a.exited)/count(*)*100,2) as churn_rate
from customer c join account a
on c.customerid=a.customerid
group by c.geography
order by churn_customers desc;

-- Insight: Germany's churn rate is 32.46%, about double that of France
--          and Spain.


-- ============================================================
-- Q3) Do male or female customers leave the bank more?
-- ============================================================
select * from customer;
select gender,count(*) total_customer
from customer
group by gender;
select c.gender,count(*) total_customers,
    sum(a.exited) as total_churn,
    round(sum(a.exited)/count(*)*100,2) as churn_gender_rate
from customer c join account a
on c.customerid=a.customerid
group by c.gender;

-- Insight: Churn is higher among female customers: 1139 women (25.08%).


-- ============================================================
-- Q4) Which age group has the highest churn?
-- ============================================================
select
    case when c.age between 18 and 30 then '18_30'
        when c.age between 31 and 40 then '31_40'
        when c.age between 41 and 50 then '41_50'
        when c.age between 51 and 60 then '51_60'
        else '60+' end as age_group,
    count(*) as total_customers,
    sum(a.exited) as total_churn,
    round(sum(a.exited)/count(*)*100, 2) as churn_rate
from customer c join account a
on c.customerid = a.customerid
group by age_group
order by age_group;

-- Insight: The 51-60 age group has the highest churn rate (56.21%).


-- ============================================================
-- Q5) How does churn differ between active and inactive customers?
-- ============================================================
select * from account;
select isactivemember,count(*) total_customer,
    sum(exited) total_churn,
    round(sum(exited)/count(*)*100,2) churn_rate
from account
group by isactivemember;

-- Insight: Inactive customers leave at about twice the rate of active ones.


-- ============================================================
-- Q6) How does churn change with the number of products?
-- ============================================================
select numofproducts,
    count(*) total_customer,
    sum(exited) total_churn,
    round(sum(exited)/count(*)*100,2) churn_rate
from account
group by numofproducts;

-- Insight: Customers with 2 products stay the most. Almost all with 3 or 4
--          products have left, but these groups are small (266 and 60),
--          so this result should be presented with care.


-- ============================================================
-- Q7) What is the average balance of churned and retained customers?
-- ============================================================
select exited, round(avg(balance),2) as avg_balance
from account
group by exited;

-- Insight: Customers who left have a higher average balance, which means
--          customers with more money leave more.


-- ============================================================
-- Q8) Who leaves more: new (low tenure) or old (high tenure) customers?
-- ============================================================
select c.tenure, count(*) as total, sum(a.exited) as churned,
    round(sum(a.exited)*100.0/count(*),2) as churn_rate
from customer c join account a on c.customerid = a.customerid
group by c.tenure
order by c.tenure;

-- Insight: The churn rate stays between about 17% and 23% across all years
--          (Tenure 0: 23.00%, Tenure 7: 17.22%, Tenure 10: 20.61%).
--          Tenure shows no clear effect on churn.


-- ============================================================
-- Q9) How does churn change with credit score?
-- ============================================================
select case when creditscore < 500 then 'below 500'
            when creditscore < 600 then '500-599'
            when creditscore < 700 then '600-699'
            when creditscore < 800 then '700-799'
            else '800+' end as score_group,
    count(*) as total, sum(a.exited) as churned,
    round(sum(a.exited)*100.0/count(*),2) as churn_rate
from customer c join account a on c.customerid = a.customerid
group by score_group
order by score_group;

-- Insight: Churn is slightly higher for low credit scores, but the gap is
--          very small (23.7% vs 19.5%), so it is not a main reason.


-- ============================================================
-- Q10) What is the total balance of churned customers by country?
-- ============================================================
select c.geography, round(sum(a.balance),2) as lost_balance
from customer c join account a on c.customerid = a.customerid
where a.exited = 1
group by c.geography
order by lost_balance desc;