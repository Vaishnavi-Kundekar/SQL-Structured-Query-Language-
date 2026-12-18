-- top 10 cities by total  orders , % share of these cities 
select * from customers;
select * from orders;

select cities.city_name as City_Name,
count(orders.order_id) as Total_Orders,
concat( round((count(orders.order_id)/(select count(order_id) from orders) *100),2), "%") as shared_percent 
from cities 
join customers on cities.city_id=customers.city_id
join orders on orders.customer_id = customers.customer_id 
group by cities.city_name 
order by Total_Orders desc limit 10 ;