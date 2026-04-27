select sum(od.total_price) as tong_doanh_thu
from orders o
join order_details od on o.id = od.order_id
where o.status = 'completed';

select category as ten_danh_muc,
       count(*) as so_luong_sp,
       avg(price) as gia_trung_binh
from products
group by category;

select c.full_name as ten_khach,
       sum(od.total_price) as tong_tien
from customers c
join orders o on c.id = o.customer_id
join order_details od on o.id = od.order_id
where o.status = 'completed'
group by c.id, c.full_name
having sum(od.total_price) > 500000;

select *
from products
where price > (
    select avg(price)
    from products
);