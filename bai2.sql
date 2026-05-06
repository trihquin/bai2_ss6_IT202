-- Sửa lại:
SELECT hotel_id, MIN(price_per_night)
FROM Rooms
GROUP BY Hotel_id;

-- Trên môi trường MySQL 8.0 (chế độ Strict Mode), câu lệnh này văng lỗi
-- vì sql 8.0  sẽ kiểm soát chặt hơn về mặt logic. Trong trường hợp trên bị lỗi vì ở phần SELECT có room_name, tuy nhiên room_name không nằm trong GROUP BY cũng không phải hàm tổng hợp, vậy nên sẽ bị báo lỗi.