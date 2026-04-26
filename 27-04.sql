use mini_mart;

select sum(od.total_price) as Total
from order_details od
join orders o on od.or_id = o.or_id
where status = 'completed';

select category as 'Tên danh mục', count(pro_id) as 'Số lượng SP', avg(price) as 'Giá trung bình'
from products
group by category;
 
select c.full_name as 'Tên khách', sum(od.total_price) as 'Tổng tiền đã chi'
from order_details od
join orders o on od.or_id = o.or_id
join customers c on o.cus_id = c.cus_id
where status = 'completed'
group by c.cus_id
having sum(od.total_price) > 500000;

select *
from products
where price > (
	select avg(price)
    from products
);