select p.prod_id, SUM(ol.quantity * p.price) as total_income
from orders o 
join orderlines ol using(orderid)
join products p using(prod_id)
group by p.prod_id
order by total_income DESC
limit 10;

select p.prod_id, SUM(ol.quantity * p.price) as total_income
from orders o 
join orderlines ol using(orderid)
join products p using(prod_id)
group by p.prod_id
order by total_income desc;


select p.prod_id, 
       coalesce(SUM(ol.quantity * p.price), 0) as total_income
--       SUM(ol.quantity * p.price) as total_income
from products p
left join orderlines ol using(prod_id)
group by p.prod_id
order by total_income;

select p.prod_id, p.price,
--       SUM(ol.quantity) as sales
COALESCE(SUM(ol.quantity), 0) AS sales
from products p
left join orderlines ol using(prod_id)
group by p.prod_id
order by sales asc




SELECT 
    p.category,
    COUNT(DISTINCT p.prod_id) AS product_count,
    COALESCE(SUM(ol.quantity), 0) AS units_sold,
    COALESCE(SUM(ol.quantity * p.price), 0) AS total_revenue
FROM products p
LEFT JOIN orderlines ol USING (prod_id)
GROUP BY p.category
ORDER BY total_revenue DESC;


SELECT 
    c.categoryname,
    COUNT(DISTINCT p.prod_id) AS product_count,
    COALESCE(SUM(ol.quantity), 0) AS units_sold,
    COALESCE(SUM(ol.quantity * p.price), 0) AS total_revenue
FROM products p
LEFT JOIN orderlines ol USING (prod_id)
join categories c using(category)
GROUP BY c.categoryname
ORDER BY total_revenue DESC;
