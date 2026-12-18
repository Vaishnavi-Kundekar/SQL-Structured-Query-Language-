USE tata1mg_db;
# total orders,delivered orders, revenue and AOV     --- oct 2026
select * from orders;    -- 1000 rows 

select count(order_id) as Total_orders from orders;      -- 29998
select count(order_id) as Delivered_orders from orders where order_status="Delivered";      -- 27904
select sum(order_value) as Revenue from orders  where order_status="Delivered";       -- 32611467.81 
select round(sum(order_value)/count(order_id),2) as AOV from orders;-- 1162.806459    after using round: 1162.81


-- now this is for allover but i want it for oct 2026 
select count(order_id) as Total_orders from orders
where year(order_datetime)=2026 and month(order_datetime)=10;    -- 1800

select count(order_id) as Delivered_orders from orders
where order_status="Delivered"
and year(order_datetime)=2026 and month(order_datetime)=10;    -- 1658 

select sum(order_value) as Revenue from orders  where order_status="Delivered"
and year(order_datetime)=2026 and month(order_datetime)=10;      -- 1897452.05


select round(sum(order_value)/count(order_id),2) as AOV from orders
where year(order_datetime)=2026 and month(order_datetime)=10;     -- 1129.70



