/* 
 * KỊCH BẢN: TRUY QUÉT TÀI KHOẢN ĐẦU CƠ (SPAM/FRAUD DETECTION)
 * ---------------------------------------------------------
 * LOGIC XỬ LÝ:
 * 1. GROUP BY user_id: Nhóm dữ liệu theo từng khách hàng.
 * 2. COUNT(*): Đếm tất cả các dòng để lấy tổng số lần đặt phòng.
 * 3. SUM(CASE WHEN...): Chỉ cộng thêm 1 nếu trạng thái là 'CANCELLED'.
 * 4. HAVING: Lọc các user thỏa mãn đồng thời cả 2 ngưỡng vi phạm.
 */

-- [Thực thi]: Truy xuất danh sách các tài khoản nghi vấn
SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_count
FROM 
    Bookings
GROUP BY 
    user_id
-- Điều kiện lọc ĐỒNG THỜI các tiêu chí gian lận
HAVING 
    COUNT(*) >= 10 
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;

/*
 * LƯU Ý: 
 * - Kỹ thuật SUM(CASE WHEN...) giúp ta "đếm" có điều kiện mà không cần 
 *   phải viết nhiều câu Subquery phức tạp, giúp tối ưu hiệu năng.
 */