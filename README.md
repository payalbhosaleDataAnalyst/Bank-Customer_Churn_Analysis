# Bank Customer Churn Analysis (SQL)

## Project Overview
This project uses MySQL to study which bank customers leave (churn) and which groups leave more often.

## Tools
MySQL, Power BI


## Database
| Table | Columns |
|---|---|
| `customer` | CustomerId, Surname, CreditScore, Geography, Gender, Age, Tenure, EstimatedSalary |
| `account` | CustomerId, Balance, NumOfProducts, IsActiveMember, Exited, HasCrCard |

`Exited = 1` means the customer has left the bank.

## Business Questions
1. What is the overall churn rate?
2. Which country has the highest churn?
3. Do male or female customers leave more?
4. Which age group has the highest churn?
5. How does churn differ between active and inactive members?
6. How does churn change with the number of products?
7. What is the average balance of customers who left and who stayed?
8. Does tenure affect churn?
9. How does churn change with credit score?
10. How much balance was held by churned customers in each country?

## Key Insights
- The overall churn rate is **20.37%** (2,037 customers).
- Total balance of churned customers is **185.59M**, of which **97.97M** is from Germany.
- **Germany** has a churn rate of **32.46%**, about double that of France and Spain.
- **Female** customers churn at a higher rate (**25.08%**).
- The **51-60** age group has the highest churn rate (**56.21%**).
- **Inactive** members leave at about twice the rate of active members.
- Customers with **2 products** stay the most. Almost all with 3 or 4 products left, but these groups are small (266 and 60).
- Customers who left had a **higher average balance**.
- **Tenure** shows no clear effect (about 17% to 23% across all years).
- **Credit score** has only a small effect (23.7% vs 19.5%).

## Recommendations
- Study why churn is high in Germany.
- Run engagement campaigns for inactive members.
- Design retention offers for customers aged 41-60 and for high-balance customers.
- Review the experience of customers holding 3 or more products.

## How to Run
1. Run the `CREATE DATABASE` and `CREATE TABLE` statements in `bank_churn_analysis.sql`.
2. Import your data into the `customer` and `account` tables.
3. Run the remaining queries.

## Author
**Payal Bhosale**
[LinkedIn](https://www.linkedin.com/in/payal-bhosale-1107a8418)
