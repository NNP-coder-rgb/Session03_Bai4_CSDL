-- GP1: Giữ toàn bộ dữ liệu tại một bảng duy nhất
-- sử dụng một cột để phân biệt thông qua status

-- GP2: Chuyển các đơn hàng đã bị hủy sang một bảng khác
-- Bảng gốc chỉ lưu giữ liệu sống

-- So sánh
-- Giai phong bo nho: GP1: không , GP2: có
-- Tốc độ truy vấn: GP1: trung bình   GP2: Nhanh
-- tính toàn vẹn: GP1: rất cao, dẽ truy vấn lại,   GP2: Cao vì câu lệnh phức tạp hơn

CREATE TABLE Orders_Archive (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20),
    ArchivedDate DATETIME DEFAULT GETDATE()
);

INSERT INTO Orders_Archive (OrderID, CustomerName, OrderDate, TotalAmount, Status)
SELECT OrderID, CustomerName, OrderDate, TotalAmount, Status
FROM ORDERS
WHERE Status = 'Canceled';

DELETE FROM ORDERS 
WHERE Status = 'Canceled';

