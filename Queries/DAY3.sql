#Question 1 — Loan Portfolio Overview
#The bank wants an overview of its loan portfolio.
#Write a query displaying:
#- loan_id
#- loan_amount
#- The customer region
#- The product_name
#Use the relevant tables to bring all this information together#

select 
	loans.loan_id,
    loans.loan_amount, 
    customers.region, 
    products.product_name
from loans
inner join customers
on customers.customer_id = loans.customer_id
inner join products
on products.product_id = loans.product_id;
    
    
    
#Question 2 — Defaulted Loans by Product
#The risk department wants to understand which product types have the most defaults.
#Write a query displaying:
#- product_type
#- The number of defaulted loans for each product type.

select
	products.product_type,
    sum(loans.status = "Defaulted") as defaulted_loans
from products
inner join loans 
on products.product_id = loans.product_id
group by products.product_type;


#Question 3 — Customers Without Loans
#The bank wants to identify customers who have registered but never taken out a loan.
#Display:
#- customer_id
#- first_name
#- region

select 
	customers.customer_id,
    customers.first_name,
    customers.region
from customers 
left join loans 
on customers.customer_id = loans.customer_id
where loans.loan_id is null;



#Question 4 — Total Amount Lent by Region
#The bank wants to compare its lending activity across regions.
#Display:
#- region
#- The total amount lent in each region.
#Order the results from the highest total amount lent to the lowest.

select
	customers.region,
    sum(loans.loan_amount) as total_amount_lent
from customers
inner join loans
on customers.customer_id = loans.customer_id
group by customers.region 
order by sum(loans.loan_amount) desc;

#Question 5 — Unpaid Repayments by Loan
#The collections department wants to identify loans with outstanding repayments.
#For each loan, display:
#- loan_id
#- The number of repayments that have not yet been paid (paid_date IS NULL).
#Include loans even if they have no repayments.

select 
	loans.loan_id,
    sum(repayments.paid_date is null) as repayment_not_yet_paid
from loans
left join repayments 
on loans.loan_id = repayments.loan_id
group by loans.loan_id;

