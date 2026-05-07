/*
ĐỐI VỚI CƠ CHẾ NOT IN: nó sẽ duyệt qua 1 lượt danh sách 5 triệu user rồi tìm  lần lượt từng ĐỐI TƯỢNG CẦN TÌM trong danh sách đó.
còn với NOT EXISTS: nó sẽ duyết qua nếu thấy ĐỐI TƯỢNG CẦN TÌM là ngay lập tức dừng lại.
VÌ THẾ TRONG TRƯỜNG HỢP NÀY bạn B chiến thắng về mặt hiệu năng do NOT EXISTS có cơ chế đưa ra được kết quả
tối ưu và nhanh nhết hơn là NOT IN sẽ làm nó ngốn nhiều dung lượng gây ngộp với số lượng lớn
*/
SELECT s.email
FROM Students AS s
WHERE NOT EXISTS (
    
    SELECT 1 
    FROM Payments AS p
    WHERE p.student_id = s.id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date <= '2024-12-31'
);