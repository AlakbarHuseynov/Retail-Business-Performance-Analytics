SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';


select COUNT(*)
from customers 
where phone is null