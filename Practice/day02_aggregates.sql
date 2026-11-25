## select count##
select count(*)
from loans; 
select count(*) as total_loans
from loans; 
select count(paid_date)
from repayments;

select count(*)
from customers; 
select count(*)
from loans; 
select count(paid_date)
from repayments; 

## select sum()##
select sum(loan_amount)
from loans;
select sum(amount_due)
from repayments;
select sum(amount_paid)
from repayments; 

## select avg() ##
select avg(loan_amount) as average_loan_amount
from loans; 
select avg(interest_rate) as average_interest_rate
from loans;
select avg(annual_income) as average_annual_income
from customers;

## select min() and select max() ##
select min(loan_amount) as samllest_loan_amount
from loans;
select max(loan_amount) as highest_loan_amount
from loans;
select min(credit_score) as lowest_credit_score
from loans; 
select max(interest_rate) as highest_interest_rate
from loans;

## group by ##

select employment_status, count(*) as total_customers 
from customers 
group by employment_status;
select status, count(*) as number_of_loans
from loans
group by status;
select product_id, sum(loan_amount) as amount_lent_per_loan_product
from loans 
group by product_id;
select employment_status, avg(annual_income) as avg_annual_income_per_employment_status
from customers
group by employment_status;
select region 
from customers
group by region 
having count(*) > 40; 
select status, avg(credit_score) as average_credit_score
from loans 
where status in ("Defaulted", "Repaid")
group by status;