## Count how many customers there are in each region

select region,  count(first_name) as customers_per_region
from customers
group by region;

## Calculate the total amount lent for each loan status

select status, sum(loan_amount) as amount_lent_per_status
from loans
group by status;

## Calculate the average loan amount for each product ID

select product_id, avg(loan_amount) as avg_loan_amount_per_product_id
from loans
group by product_id;

## Find the employment statuses where the average annual income is grater than £30000

select employment_status, avg(annual_income) as avg_annual_income_greater_than_30000_per_employment_status
from customers
group by employment_status
having avg(annual_income) > 30000; 

## Find the number of distinct customer who have taken out a loan
select count(distinct customer_id) as number_of_loan_taken
from loans;


