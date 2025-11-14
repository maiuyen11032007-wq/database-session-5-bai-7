use sakila;
-- NHIỆM VỤ 1
select customer_id, amount, payment_date
from payment
where payment_date > '2005-08-01' and amount > '9.00'
order by amount desc;
-- NHIỆM VỤ 2
select payment_id, customer_id, staff_id, amount
from payment
where amount = '0.00' or (staff_id = '1' and amount > '10.00')
order by customer_id asc;
-- NHIỆM VỤ 3
/*
- Khách hàng VIP: Dựa vào kết quả Nhiệm vụ 1, em nhận thấy nhóm khách hàng chi tiêu nhiều với giá trị lớn hơn 9.00;
được thực hiện sau ngày 01/08/2005 với khoảng giá trị giao động khá lớn là 2.01. Việc sắp xếp giá trị giảm dần giúp 
xác định được khách hàng có mức chi tiêu cao nhất, xác định được xu hướng chi tiêu của nhóm khách hàng này, dễ dàng 
lọc theo nhóm chi tiêu nhỏ hơn trong nhóm chi tiêu này, từ đó định hình hướng kinh doanh tiếp theo.
- Giao dịch Bất thường: Các giao dịch có giá trị bằng 0.00 có thể là dấu hiệu của việc hệ thống lỗi khiến khách hàng
không hài lòng, các chương trình khuyến mãi không có hiệu quả. Quản lý cửa hàng cần quan tâm đến những giao dịch này 
để giúp cho việc phân tích hướng kinh doanh tiếp theo để khắc phục các giao dịch bất thường, giúp cho tối ưu hóa chi 
phí, quản lý các cửa hàng cho thuê và duy trì tính minh bạch của dữ liệu kinh doanh.
- Hiệu suất nhân viên: Kết quả nhiệm vụ 2 cho thấy nhân viên staff_id = 1 có xử lý các giao dịch giá trị cao, đây là
dấu hiệu tốt và nhân viên này rất có tiềm năng. Để chắc chắn kết luận trên, ta nên tham khảo thêm các thông số về số
giao dịch đã xử lý thành công, phản hồi từ khách hàng và mục tiêu công ty đề ra nhân viên này đã đạt được hoặc vượt 
qua chưa.
*/
                                                                                                                       

