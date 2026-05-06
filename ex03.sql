-- Để giải quyết yêu cầu của đội Anti-Fraud, chúng ta cần thực hiện các bước tư duy sau:

-- Gom nhóm (GROUP BY): Chúng ta cần thống kê theo từng khách hàng, nên chắc chắn phải gom nhóm theo user_id.

-- Đếm tổng số đơn: Sử dụng hàm COUNT(*) để đếm tất cả các bản ghi thuộc về user_id đó, bất kể trạng thái nào.

-- Đếm đơn bị hủy (Mấu chốt): Để đếm riêng các đơn 'CANCELLED' trong cùng một câu SELECT, chúng ta sử dụng cơ chế "đánh dấu":

-- Sử dụng CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END.

-- Với mỗi dòng dữ liệu, nếu trạng thái là hủy, nó sẽ trả về số 1, ngược lại là 0.

-- Khi bao bọc bởi hàm SUM(), hệ thống sẽ cộng tất cả các số 1 đó lại. Kết quả chính là tổng số đơn bị hủy.

-- Lọc điều kiện (HAVING): Vì cả hai điều kiện (Tổng đơn >= 10 và Đơn hủy > 5) đều dựa trên kết quả của hàm tổng hợp, chúng ta phải đặt chúng trong mệnh đề HAVING.

SELECT user_id,COUNT(*) AS total_bookings,SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING total_bookings >= 10 AND cancelled_bookings > 5;