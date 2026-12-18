-- compare fever and cold sales in sept-oct 2026 with sept-oct 2025 by region with yearofyear growth percntage
select * from products;  -- fever and cold
select * from orders;   -- datetime
select * from order_items;   -- fulfilled
select * from cities;  -- cities 
select * from customers;
 
with cte1 as(
select cities.city_name,
orders.order_datetime,
order_items.quantity*order_items.unit_price as sales 
from cities join customers
using(city_id)
join orders using(customer_id) 
join order_items using(order_id)
join products using(product_id)
where products.category="Fever & Cold" 
and order_items.item_status="fulfilled"),

cte2025 as (select city_name,sum(sales) as sales_2025
from cte1 
where order_datetime >= "2025-09-01" and order_datetime <="2025-10-31"
group by city_name),

cte2026 as (select city_name,sum(sales) as  sales_2026
from cte1 
where order_datetime >= "2026-09-01" and order_datetime <="2026-10-31"
group by city_name)

select cte2025.city_name , cte2025.sales_2025 , cte2026.sales_2026,
round((((cte2026.sales_2026-cte2025.sales_2025)/cte2025.sales_2025)*100),2) yoy
from cte2025 join cte2026 
using(city_name)
order by yoy desc;
