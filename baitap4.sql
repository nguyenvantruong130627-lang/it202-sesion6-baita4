-- hướng 1: rất không khuyến khích sử dụng vì khi mình đem 1 đống dữ liệu đó mà đem đi group by rồi lọc bằng having rất nặng trong khi mình khống cần các dữ liệu thừa 
-- hướng 2: lọc hết dữ liệu gốc dẫn đến các quá trình sau nhanh gọn lẹ cpu chạy mượt mà, không tốn nhiều tài nguyên 

select id_hotel , sum(case when status = 'COMPLETED' then 1 else 0 end) total_completed , avg(total_price) avg_price from bookings
where status not in ('cancelled','error')
group by id_hotel
having total_completed > 50 and avg_price > 3000000;
