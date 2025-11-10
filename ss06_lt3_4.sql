CREATE TABLE Customer (
      id SERIAL PRIMARY KEY,
      name VARCHAR(100),
      email VARCHAR(100),
      phone VARCHAR(20),
      points INT
);

INSERT INTO Customer (name, email, phone, points) VALUES
      ('Nguyễn Văn A', 'a.nguyen@example.com', '0901111111', 10),
      ('Trần Thị B', 'b.tran@example.com', '0902222222', 50),
      ('Lê Văn C', 'c.le@example.com', '0903333333', 100),
      ('Phạm Thị D', 'd.pham@example.com', '0904444444', 20),
      ('Hoàng Văn E', 'e.hoang@example.com', '0905555555', 75),
      ('Đỗ Thị F', 'f.do@example.com', '0906666666', 120),
      ('Vũ Văn G', NULL, '0907777777', 30),
      ('Vũ Văn G', NULL, '0907777777', 30);

-- Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
    select distinct name from Customer;

-- Tìm các khách hàng chưa có email (IS NULL)
    select id, name, email, phone, points
        from Customer
    where email isnull;

-- Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
select id, name, email, phone, points
from Customer
order by points desc
limit 3
offset 1;

-- Sắp xếp danh sách khách hàng theo tên giảm dần
select id, name, email, phone, points
from Customer
order by name desc;

/*
 LT4
 */

CREATE TABLE OrderInfo (
   id SERIAL PRIMARY KEY,
   customer_id INT,
   order_date DATE,
   total NUMERIC(10, 2),
   status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customer(id)
);

INSERT INTO OrderInfo (customer_id, order_date, total, status) VALUES
   (1, '2025-11-01', 150.75, 'Completed'),
   (3, '2025-11-02', 850.00, 'Processing'),
   (2, '2025-11-05', 345.99, 'Completed'),
   (1, '2025-11-07', 20.50, 'Cancelled'),
   (5, '2025-11-08', 1200.00, 'Delivered');

-- Truy vấn các đơn hàng có tổng tiền lớn hơn 500,000
    select id, customer_id, order_date, total, status
        from OrderInfo
    where total > 500;

-- Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
select id, customer_id, order_date, total, status
from OrderInfo
where order_date between '2025-10-01' and '2025-10-31';

-- Liệt kê các đơn hàng có trạng thái khác “Completed”
select id, customer_id, order_date, total, status
from OrderInfo
where status ilike 'Completed';

-- Lấy 2 đơn hàng mới nhất
select id, customer_id, order_date, total, status
from OrderInfo
order by order_date desc
limit 2;


