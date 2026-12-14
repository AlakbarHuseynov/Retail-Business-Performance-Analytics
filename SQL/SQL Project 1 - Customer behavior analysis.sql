select COUNT( distinct customerid) as unique_customers
from customers c;



select o.customerid, SUM(totalamount) as how_much_spent
from orders o
group by customerid
order by how_much_spent DESC
limit 10;



with repeated_table as (
select o.customerid,
       COUNT(customerid) as count_of_repeation
from orders o
group by customerid 
)
select * 
from repeated_table 
where count_of_repeation > 1
order by customerid;



select o.customerid,
       COUNT(o.orderid) as order_count
from orders o
group by o.customerid
order by o.customerid



select o.customerid,
       COUNT(o.orderid) as order_count,
       case
       	when COUNT(o.orderid) = 1 then 'One-Time Buyer'
       	when COUNT(o.orderid) between 2 and 3 then 'Occasional Buyer'
       	when COUNT(o.orderid) between 4 and 7 then 'Repeat / Regular Buyer'
       	when COUNT(o.orderid) >= 8 then 'VIP / Loyal Buyer'
       end as customer_type   
from orders o
group by o.customerid
order by o.customerid
	


