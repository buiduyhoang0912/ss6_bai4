/* 1. Đề xuất (đề bài)
2. So sánh
Gánh nặng tính toán: 
- Cách 1: Cao, do phải thực hiện tính toán và gom nhóm trên tập 
dl khổng lồ bao gồm cả đơn lỗi, hủy
- Cách 2: Thấp, CPU chỉ xử lý tập dl đã đc tính lọc qua mệnh đề
WHERE
Gánh nặng RAM: 
- Cách 1: Rất lớn, RAM phải lưu trữ các nhóm chứa hàng triệu 
bản ghi không hợp lệ trước khi bị loại bỏ bởi HAVING
- Cách 2: Tối ưu, RAM chỉ cần giữ các bản ghi thỏa mãn điều kiện thành công
để thực hiện gom nhóm
Hiệu năng chung
- Cách 1: Chậm, gây nghẽn hệ thống nếu dữ liệu lớn
- Cách 2: Nhanh */

-- Thực thi
SELECT hotel_id
FROM bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(id) >= 50 AND AVG(total_price) > 3000000;