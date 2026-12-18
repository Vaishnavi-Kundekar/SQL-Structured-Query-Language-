-- for each express cities find percent of delivered orders delivered after 60 minutes 
select * from orders;

with cte1 as (select cities.city_name,
timestampdiff(minute,orders.order_datetime,orders.delivered_datetime) as minutes_taken
from cities 
join customers using (city_id)
join orders using(customer_id)
where orders.delivery_type="Express")

select city_name, round(((sum(minutes_taken>60)/count(minutes_taken))*100 ),2) as percent_of_late_delivered_items from cte1
group by city_name
order by percent_of_late_delivered_items desc;
