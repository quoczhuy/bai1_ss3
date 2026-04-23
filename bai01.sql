CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';

-- Phân tích nguyên nhân lỗi:
-- Lệnh UPDATE của thực tập sinh bị thiếu mệnh đề WHERE để lọc dữ liệu.
-- Trong SQL, nếu chạy lệnh UPDATE mà không có WHERE, hệ quản trị cơ sở dữ liệu sẽ tự động áp dụng thao tác cập nhật lên toàn bộ các dòng (record) hiện có trong bảng.
-- Do đó, lệnh gốc đã làm giảm giá 10% cho cả rau và sữa. Để khắc phục và đáp ứng đúng nghiệp vụ Marketing, chỉ cần bổ sung điều kiện WHERE Category = 'Electronics' để giới hạn phạm vi cập nhật.