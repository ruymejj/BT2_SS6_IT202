-- Lỗi ONLY_FULL_GROUP_BY xuất hiện vì một nguyên tắc logic cốt lõi trong SQL:
-- Tính không xác định: Khi thực hiện GROUP BY hotel_id, database sẽ gộp nhiều phòng thành một dòng duy nhất đại diện cho khách sạn đó.
-- Mâu thuẫn dữ liệu: Trong một khách sạn có thể có nhiều loại phòng với tên khác nhau. Nếu bạn SELECT room_name, database sẽ không biết phải hiển thị tên của phòng nào trong kết quả gộp, vì mỗi thành phố/khách sạn chỉ được trả về một dòng duy nhất.

-- Sửa lỗi
SELECT hotel_id, 
    MIN(price_per_night) AS lowest_price FROM Rooms
GROUP BY hotel_id;