/* 1. Giải pháp kiến trúc: Tác dụng của Scalar Subquery trong mệnh đề SELECT
Khái niệm: Scalar Subquery là một câu lệnh SELECT lồng bên trong một câu lệnh khác và chỉ trả về duy nhất một giá trị (một ô dữ liệu).
Tại sao nó giải quyết được bài toán "Vừa chi tiết - Vừa tổng quan"
Vấn đề của GROUP BY: Nếu bạn dùng AVG(price) kèm theo GROUP BY title, SQL sẽ tính giá trung bình của từng khóa học (thường là chính nó), 
chứ không phải trung bình của cả sàn. Nếu không có GROUP BY, hàm AVG sẽ gộp mọi dòng lại thành một, làm mất tên từng khóa học.
Sức mạnh của Scalar Subquery: Khi đặt (SELECT AVG(price) FROM Courses) ngay trong mệnh đề SELECT, 
SQL sẽ thực hiện phép tính này một lần duy nhất để lấy ra con số trung bình chung (ví dụ: 400k).
 Sau đó, nó "áp" con số này vào từng dòng của bảng Courses.
Kết quả: Bạn có thể thoải mái in ra title, price (chi tiết từng dòng) 
và đồng thời lấy giá trị trung bình chung (tổng quan) để thực hiện phép trừ ngay trên cùng một dòng mà không cần gộp dữ liệu.*/
SELECT title, price,
-- Scalar Subquery tính giá trung bình sàn và thực hiện phép trừ
    (price - (SELECT AVG(price) FROM Courses)) AS Price_Difference
FROM Courses;