DROP DATABASE user_management;
CREATE DATABASE user_management;

USE user_management;

CREATE TABLE users(
	id int primary key auto_increment,
    name varchar(255),
    total_orders int
);

INSERT INTO users (name, total_orders) VALUES
('User01', 0),
('User02', 15),
('User03', 230),
('User04', NULL),
('User05', 87),
('User06', 1200),
('User07', 5),
('User08', 340),
('User09', 999),
('User10', 12),
('User11', NULL),
('User12', 450),
('User13', 3),
('User14', 780),
('User15', 56),
('User16', 2100),
('User17', 1),
('User18', 670),
('User19', 33),
('User20', NULL),
('User21', 1450),
('User22', 98),
('User23', 500),
('User24', 7),
('User25', 3200);

SELECT 
    name AS "Tên khách hàng",
    CASE
        WHEN total_orders BETWEEN 0 AND 100 THEN 'Bạc'
        WHEN total_orders BETWEEN 101 AND 500 THEN 'Vàng'
        WHEN total_orders > 500 THEN 'Kim cương'
        ELSE 'Gạch'
    END AS "Xếp hàng"
FROM users
ORDER BY total_orders DESC;

-- Giải thích:
-- Về rẽ nhánh: Em dùng CASE để làm việc đó, tùy thuộc vào giá trị của total_orders mà giá trị của hàng sẽ khác nhau. Sau đó em đặt tên cột ở cuối "AS 'tên_cột'"
-- Em không bắt giá trị null, em để order by tự so sánh. Để dễ hiểu, NULL > 100 = sai, NULL < 500 = sai. Từ đó nó tự đẩy xuống rank thấp nhất, áp dụng cho cả CASE em của em