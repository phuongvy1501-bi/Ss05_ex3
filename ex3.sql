/* * CHIẾN THUẬT: TỐI ƯU GÁN ĐƠN (DRIVER ASSIGNMENT)
 * ----------------------------------------------
 * MỤC TIÊU: Tìm tài xế gần nhất, uy tín nhất và đang sẵn sàng.
 * QUY TẮC SẮP XẾP: 
 * 1. Ưu tiên Khoảng cách (Gần nhất đứng đầu).
 * 2. Nếu bằng khoảng cách -> Ưu tiên Điểm tín nhiệm cao hơn.
 */

SELECT 
    driver_id, 
    full_name, 
    distance_km, 
    trust_score
FROM 
    Drivers
WHERE 
    -- Điều kiện 1: Tài xế phải đang sẵn sàng nhận đơn
    status = 'AVAILABLE'
    
    -- Điều kiện 2: Vượt qua ngưỡng điểm tín nhiệm (Tham số đã được Backend chuẩn hóa)
    AND trust_score >= 80 

-- Sắp xếp đa tầng (Multi-level Sorting)
ORDER BY 
    -- Tầng 1: Khoảng cách tăng dần (Ai gần quán hơn thì đứng trước)
    distance_km ASC, 
    
    -- Tầng 2: Điểm tín nhiệm giảm dần (Nếu cùng khoảng cách, ai uy tín hơn đứng trước)
    trust_score DESC;

/*
 * GHI CHÚ KỸ THUẬT: 
 * - Việc lọc 'AVAILABLE' giúp loại bỏ ngay các tài xế đang bị khóa hoặc bận.
 * - Order by distance_km ASC giúp giải quyết triệt để nỗi đau "đồ ăn nguội".
 */