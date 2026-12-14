select prod_id,
  case
	when i.quan_in_stock = 0 then 'Out of Stock'
	when (i.quan_in_stock BETWEEN 1 and 50) and (i.sales BETWEEN 0 and 20) then 'Low Demand / Low Stock'
	when (i.quan_in_stock BETWEEN 1 and 50) and i.sales > 20 then 'Restock Soon / Low Stock'
	when (i.quan_in_stock between 50 and 250) and i.sales > 20 then 'Healthy Stock'
	when i.quan_in_stock > 250 and (i.sales BETWEEN 1 and 20) then 'Overstock'
	when i.quan_in_stock > 50 and i.sales = 0 then 'Deadstock'
	else 'Not in a Category'
  end as stock_status
from inventory i
order by i.sales;




SELECT
    stock_status,
    COUNT(DISTINCT prod_id) AS product_count
FROM (
    SELECT
        prod_id,
        CASE
            WHEN quan_in_stock = 0 THEN 'Out of Stock'
            WHEN quan_in_stock BETWEEN 1 AND 50
                 AND sales BETWEEN 0 AND 20 THEN 'Low Demand / Low Stock'
            WHEN quan_in_stock BETWEEN 1 AND 50
                 AND sales > 20 THEN 'Restock Soon / Low Stock'
            WHEN quan_in_stock BETWEEN 51 AND 250
                 AND sales > 20 THEN 'Healthy Stock'
            WHEN quan_in_stock > 250
                 AND sales BETWEEN 1 AND 20 THEN 'Overstock'
            WHEN quan_in_stock > 50
                 AND sales = 0 THEN 'Deadstock'
            WHEN quan_in_stock BETWEEN 51 AND 250
                 AND sales BETWEEN 1 AND 20 THEN 'Moderate Stock / Low Demand' 
            WHEN quan_in_stock > 250
     AND sales > 20 THEN 'High Stock / High Demand'
            ELSE 'Not in a Category'
        END AS stock_status
    FROM inventory
) AS inventory_status
GROUP BY stock_status
ORDER BY product_count DESC;

	
