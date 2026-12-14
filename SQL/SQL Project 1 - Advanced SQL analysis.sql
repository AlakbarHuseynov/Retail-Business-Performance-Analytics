select *
from (select p.category, COUNT(p.prod_id) as number_of
      from products p
      group by p.category
      having p.category between 5 and 15
      order by p.category 
      )
where number_of > 620



select p.category, 
       p.prod_id,
       p.title, 
       RANK() over(partition by p.category order by p.prod_id),
       LAG(p.title) over() as one_before
from products p 	
