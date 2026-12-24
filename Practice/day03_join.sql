USE loan_portfolio1;
##inner join (only records that match in both tables)##

select *
from loans 
inner join customers
on loans.customer_id = customers.customer_id;

select 
	loans.loan_id,
    loans.loan_amount,
    customers.first_name
from loans
inner join customers 
on loans.customer_id = customers.customer_id;

select 
	loans.loan_id,
    loans.loan_amount,
    products.product_name
from loans
inner join products 
on loans.product_id = products.product_id;

select 
	customers.first_name,
    loans.loan_id
    from loans
    inner join customers
    on loans.customer_id = customers.customer_id;
    
select 
customers.first_name, 
customers.annual_income, 
loans.loan_amount,
loans.interest_rate 
from customers
inner join loans
on loans.customer_id = customers.customer_id;


##left join (Everything from the left table, including unmatched records)##

select 
	loans.customer_id,
    customers.first_name,
    loans.loan_id
from customers 
left join loans
on loans.customer_id = customers.customer_id;

select 
	 customers.customer_id,
     customers.first_name,
     loans.loan_id,
     loans.loan_amount
from customers 
left join loans
on customers.customer_id = loans.customer_id;

select 
	loans.loan_id,
    loans.loan_amount,
    repayments.repayment_id,
    repayments.amount_due
from loans
left join repayments 
on loans.loan_id = repayments.loan_id;

select 
	products.product_name,
    products.product_type,
    loans.loan_id, 
    loans.loan_amount
from products
left join loans 
on products.product_id = loans.product_id;

select 
	 customers.first_name,
     loans.loan_id,
     loans.status
from customers 
left join loans
on customers.customer_id = loans.customer_id;

##anti-join : left join + is null (all the customers that don't match)##

select 
	customers.customer_id, 
    customers.first_name
from customers 
left join loans
on customers.customer_id = loans.customer_id 
where loans.loan_id is null; 

select
	products.product_id,
    products.product_name
from products
left join loans
on products.product_id = loans.product_id
where loans.loan_id is null;

select 
	loans.loan_id,
    loans.loan_amount
from loans
left join repayments 
on loans.loan_id = repayments.loan_id
where repayments.repayment_id is null; 

## join + count() / join + sum()##

select
	products.product_name,
	count(loan_id) as nb_loans_per_products 
    from products
    inner join loans
    on loans.product_id = products.product_id
    group by products.product_id;

select
	customers.first_name,
    sum(loan_amount) as total_amount_borrowed_per_customer
from customers
inner join loans
on loans.customer_id = customers.customer_id
group by customers.first_name;
    
select 
	customers.customer_id,
    customers.first_name,
    count(loan_id) as nb_of_loan_per_customer
from customers
left join loans 
on customers.customer_id = loans.customer_id
group by customer_id;
    
## join+count+sum##

select
	customers.customer_id,
    customers.first_name,
    count(loan_id) as nb_of_loan_per_customer,
    sum(loan_amount) as total_borrowed_per_customer
from customers 
left join loans 
on customers.customer_id = loans.customer_id
group by customers.customer_id;

select
	products.product_id,
    products.product_name,
    count(loan_id) as nb_loans_per_product,
    coalesce(sum(loan_amount),0) as total_amount_lent_per_products #changes null to 0
from products
left join loans
on loans.product_id = products.product_id
group by products.product_id, products.product_name;

select 
	products.product_id,
    products.product_name,
    loans.loan_id,
    loans.loan_amount
from products
left join loans
on products.product_id = loans.product_id
and loans.status = "Defaulted";

##row explosion##
select
	loans.loan_id,
    loans.loan_amount,
    count(repayments.repayment_id) as nb_of_repayments_per_loan
from loans
left join repayments 
on loans.loan_id = repayments.loan_id
group by loans.loan_id;

##left join+group by+having##
select 
	customers.customer_id,
    customers.first_name,
    count(loans.loan_id) as nb_loan_per_customer
from customers
left join loans 
on customers.customer_id = loans.customer_id
group by customers.customer_id, customers.first_name
having count(loans.loan_id) >= 2;

##full outer join (everything from both tables, including unlatched records)##

select 
	customers.customer_id, 
    customers.first_name,
    loans.loan_id,
    loans.loan_amount
from customers
left join loans 
on customers.customer_id = loans.customer_id

union 

select 
	customers.customer_id, 
    customers.first_name,
    loans.loan_id,
    loans.loan_amount
from customers
right join loans 
on customers.customer_id = loans.customer_id;