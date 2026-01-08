drop database hackathon;
create database hackathon;
use hackathon;

-- Phần 1: Tạo CSDL và các bảng

-- Bảng User
create table users (
	user_id varchar(5) primary key,
    user_name varchar(100),
    user_email varchar(100) unique,
    user_phone varchar(15) unique
);

-- Bảng Product
create table products (
	product_id varchar(5) primary key,
    product_name varchar(150),
    product_price decimal(10,2),
    stock_quantity int
);

-- Bảng Order
create table orders (
	order_id int primary key auto_increment,
    user_id varchar(5),
    order_date date,
    total_price decimal(10,2),
    order_status varchar(20),
    foreign key(user_id) references users(user_id)
);

-- Bảng Order_Detail
create table order_detail (
	order_detail_id int primary key auto_increment,
    order_id int,
    product_id varchar(5),
    quantity int,
    unit_price decimal(10,2),
	foreign key(order_id) references orders(order_id),
    foreign key(product_id) references products(product_id)
);

-- Thêm dữ liệu cho bảng User
insert into users (user_id, user_name, user_email, user_phone)
values 
('U001', 'Nguyễn Văn An', 'an.nguyen@gmail.com', "0912345678"),
('U002', 'Trần Thị Bích', 'bich.tran@gmail.com', "0923456789"),
('U003', 'Lê Hoàng Minh', 'minh.le@gmail.com', "0934567890"),
('U004', 'Phạm Thu Hà','ha.pham@gmail.com', "0945678901"),
('U005', 'Võ Quốc Huy', 'huy.vo@gmail.com', "0956789012");

-- Thêm dữ liệu cho bảng Product
insert into products (product_id, product_name, product_price, stock_quantity)
values
('P001', 'Áo thun nam', 199000, 50),
('P002', 'Quần jean nữ', 399000, 40),
('P003', 'Giày sneaker', 899000, 30),
('P004', 'Túi xách thời trang', 599000, 20),
('P005', 'Đồng hồ đeo tay', 1299000, 15);

-- Thêm dữ liệu cho bảng Order
insert into orders (order_id, user_id, order_date, total_price, order_status)
values
(1, 'U001', '2025-03-01', 1098000, 'Completed'),
(2, 'U002', '2025-03-02', 399000, 'Completed'),
(3, 'U003', '2025-03-03', 1798000, 'Processing'),
(4, 'U001', '2025-03-04', 599000, 'Cancelled'),
(5, 'U004', '2025-03-05', 1299000, 'Pending');

-- Thêm dữ liệu cho bảng Order_Detail
insert into order_detail (order_detail_id, order_id, product_id, quantity, unit_price)
values
(1, 1, 'P001', 2, 199000),
(2, 2, 'P003', 1, 899000),
(3, 3, 'P002', 1, 399000),
(4, 4, 'P005', 1, 1299000),
(5, 5, 'P004', 1, 599000);

-- Cập nhật thông tin người dùng. Hãy viết câu lệnh cập nhật số điện thoại của người dùng có user_id = 'U003' thành "096532628".
update users
set user_phone = '096532628'
where user_id = 'U003';

--  Do khách hàng đã huỷ đơn hàng có  order_id = 3 bị huỷ, Hãy viết câu lệnh cập nhật order_status thành "Cancelled".
update orders
set order_status = 'Cancelled'
where order_id = 3;

-- Viết câu lệnh xóa tất cả các bản ghi trong bảng Order có order_status là "Cancelled" và order_date trước ngày "2025-03-04".
delete from orders
where order_status = 'Cancelled' and order_date < '2025-03-04';

-- Phần 2: Truy vấn dữ liệu cơ bản

-- Liệt kê danh sách các đơn hàng gồm các cột: order_id, order_date, order_status có trạng thái là 'Completed' và ngày đặt hàng sau ngày “2025-03-01”.
select order_id, order_date, order_status
from orders 
where order_status = 'Completed' and order_date > '2025-03-01';

-- Lấy thông tin user_name, user_phone, user_email, của những người dùng có số điện thoại bắt đầu bằng “09”.
select user_name, user_phone, user_email
from users
where user_phone like '09%';

-- Hiển thị danh sách tất cả các đơn hàng gồm: order_id, user_id, order_date. Kết quả sắp xếp theo (order_date) giảm dần.
select order_id, user_id, order_date
from orders
order by order_date desc;

-- Lấy 3 bản ghi đầu tiên trong bảng Order có order_status là 'Completed'.
select *
from orders 
where order_status = 'Completed'
limit 3 offset 0;

--  Hiển thị thông tin gồm mã người dùng (user_id) và tên người dùng (user_name) từ bảng User, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (sử dụng LIMIT và OFFSET).
select user_id, user_name
from users
limit 3 offset 2;

-- Phần 3: Truy vấn nâng cao

--  Hiển thị danh sách đơn hàng gồm: order_id, user_name (từ bảng User), order_date và total_price. Chỉ lấy những đơn hàng có order_status = 'Completed'.
select order_id, u.user_name, order_date, total_price
from orders o
join users u on u.user_id = o.user_id
where order_status = 'Completed';

-- Liệt kê tất cả các sản phẩm trong hệ thống gồm: product_id, product_name và order_id tương ứng (nếu có). Kết quả phải bao gồm cả những sản phẩm chưa từng được bán.
select p.product_id, p.product_name, od.order_id
from products p
left join order_detail od on od.product_id = p.product_id;

-- Tính tổng số đơn hàng theo từng (order_status). Kết quả hiển thị 2 cột: order_status và Total_Order.
select order_status, COUNT(order_id) AS 'Total_Order'
from orders
group by order_status;

--  Thống kê số lượng đơn hàng của mỗi người dùng. Hiển thị user_id và Count_Order. Chỉ hiện những người dùng có từ 2 đơn hàng trở lên.
select u.user_id, COUNT(o.order_id) AS 'Count_Order'
from users u
join orders o on o.user_id = u.user_id
group by user_id
having Count_Order >= 2;

-- Lấy thông tin các đơn hàng gồm: (order_id, order_date, total_price) có total_price lớn hơn giá trị trung bình của tất cả các đơn hàng trong bảng Order.
select order_id, order_date, total_price
from orders
group by order_id
having total_price > (select AVG(total_price) from orders);

-- Hiển thị user_name và user_phone ủa những người dùng đã từng mua sản phẩm có product_name là “Giày sneaker”.
select u.user_name, u.user_phone
from users u
join orders o on o.user_id = u.user_id
join order_detail od on od.order_id = o.order_id
join products p on p.product_id = od.product_id
where p.product_name = 
(select product_name from products
where product_name = 'Giày sneaker');

-- Hiển thị thông tin tổng hợp gồm: order_id, user_name, product_name, quantity và unit_price.
select o.order_id AS 'order_id', u.user_name AS 'user_name', p.product_name AS 'product_name', od.quantity AS 'quantity', od.unit_price AS 'unit_price'
from order_detail od
join orders o on o.order_id = od.order_id
join users u on u.user_id = o.user_id
join products p on p.product_id = od.product_id;