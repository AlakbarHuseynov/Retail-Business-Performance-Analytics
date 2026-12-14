select SUM(o.netamount) as "Total revenue"
from orders o;

select COUNT(o.orderid)
from orders o;

select EXTRACT(year from o.orderdate)::INT as order_year,
       EXTRACT(month from o.orderdate)::INT as order_month,
       SUM(o.netamount) as "Total revenue by month"
from orders o
group by EXTRACT(month from o.orderdate),
         EXTRACT(year from o.orderdate)
order by EXTRACT(year from o.orderdate),
         EXTRACT(month from o.orderdate);
         
--         
--         
--SELECT
--    EXTRACT(YEAR FROM orderdate)::INT AS order_year,
--    COUNT(*) AS order_count,
--    MIN(orderdate) AS min_date,
--    MAX(orderdate) AS max_date
--FROM orders
--GROUP BY EXTRACT(YEAR FROM orderdate)
--ORDER BY order_year;
         



with monthly_revenue AS (
     select EXTRACT(year from o.orderdate)::INT as order_year,
            EXTRACT(month from o.orderdate)::INT as order_month,
            SUM(o.netamount) as "Total revenue by month"
     from orders o
     group by EXTRACT(month from o.orderdate),
              EXTRACT(year from o.orderdate)
     order by EXTRACT(year from o.orderdate),
              EXTRACT(month from o.orderdate))
select order_year, order_month, "Total revenue by month"
from monthly_revenue
order by "Total revenue by month" DESC
limit 1; 


--select p.category,
--       SUM(o.netamount) as "revenue for each category"
--from orders o 
--join orderlines ol using(orderid)
--join products p using(prod_id)
--group by p.category
--order by p.category

--SELECT *
--FROM orderlines
--LIMIT 10;

select p.category,
       SUM(ol.quantity*p.price) as "revenue for each category"
from orders o 
join orderlines ol using(orderid)
join products p using(prod_id)
group by p.category
order by p.category
 
            




         
