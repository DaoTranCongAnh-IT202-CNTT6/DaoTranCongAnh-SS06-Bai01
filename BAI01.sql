-- Vì sao sai?
-- WHERE chạy trước khi dữ liệu được GROUP BY
-- Nhưng SUM() là hàm tổng hợp, chỉ tồn tại sau khi nhóm dữ liệu

-- => SQL không thể dùng SUM() trong WHERE

SELECT city, SUM(revenue) AS total_revenue
FROM orders
GROUP BY city
HAVING SUM(revenue) > 0;
-- thay WHERE thành HAVING 