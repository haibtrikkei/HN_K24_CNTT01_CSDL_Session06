create database db_homework_session06;

use db_homework_session06;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name   VARCHAR(255) NOT NULL,
    city        VARCHAR(255)
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date  DATE NOT NULL,
    status      ENUM('pending', 'completed', 'cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (full_name, city) VALUES
('Nguyễn Văn An', 'Hà Nội'),
('Trần Thị Bình', 'TP.HCM'),
('Lê Văn Cường', 'Đà Nẵng'),
('Phạm Thị Dung', 'Hà Nội'),
('Hoàng Văn Em', 'Hải Phòng');

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-11-01', 'completed'),
(1, '2024-11-05', 'pending'),
(2, '2024-11-03', 'completed'),
(3, '2024-11-06', 'cancelled'),
(5, '2024-11-07', 'completed');

-- Hiển thị danh sách đơn hàng kèm tên khách hàng
select o.order_id,o.customer_id,c.full_name,
date_format(o.order_date,'%d/%m/%y') as 'order_date',o.status 
from orders o join customers c on o.customer_id = c.customer_id;

-- Hiển thị mỗi khách hàng đã đặt bao nhiêu đơn hàng
-- Thông tin gồm: Mã khách hàng, họ tên, địa chỉ, số đơn đặt
select c.customer_id,c.full_name,c.city,count(o.order_id) as 'Total_orders'
from customers c left join orders o on c.customer_id = o.customer_id
group by c.customer_id;

-- Chỉ hiển thị các khách hàng có ít nhất 1 đơn hàng
select c.customer_id,c.full_name,c.city,count(o.order_id) as 'Total_orders'
from customers c left join orders o on c.customer_id = o.customer_id
group by c.customer_id
having count(o.order_id)>=1;






