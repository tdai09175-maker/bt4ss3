-- 1. Cấu trúc bảng đơn hàng hiện tại

create database bt4;
use bt4;
drop table ORDERS;
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'

    -- Giải pháp Soft Delete thường yêu cầu thêm cột này:
    -- Trong MySQL, TINYINT(1) thường được dùng thay cho BIT
    IsDeleted TINYINT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu thực tế: Hỗn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), -- "Rác" cần xử lý
('Trần Thị B', '2023-05-20', 300000, 'Canceled'), -- "Rác" cần xử lý
('Lê Văn C', '2024-01-05', 850000, 'Completed');

delete from ORDERS
where Status = 'Canceled';

SET SQL_SAFE_UPDATES = 0;

update ORDERS
set IsDeleted=1
where Status ='Canceled';

select * from ORDERS
where Status = 'Completed'
and IsDeleted =0;

-- 3. Vấn đề truy vấn chậm:
-- Mỗi khi tìm đơn hàng "Sống", hệ thống vẫn phải quét qua đống đơn "Hủy"
SELECT * FROM ORDERS WHERE Status = 'Completed';