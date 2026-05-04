create database test;
use test;

create table FuelTypes(
fuel_type_id VARCHAR(5) not null primary key,
fuel_name varchar(100) not null,
supplier varchar(100) not null,
current_stock decimal(10,2) not null,
price_per_liter decimal(10,2) not null check (price_per_liter>0),
status varchar(20) not null default 'Available'
);
create table Pumps(
Pump_id varchar(5) primary key not null,
Pump_location varchar(100) NOT NULL,
fuel_type_id varchar(5) NOT NULL,
foreign key (fuel_type_id) references FuelTypes(fuel_type_id),
last_maintenance date,
pump_type varchar(50)
);
create table Transactions (
transaction_id int primary key not null auto_increment,
pump_id varchar(5) not null,
foreign key (pump_id) references pumps(pump_id),
customer_name varchar(100),
transation_date datetime,
liters_sold decimal(10,2) not null,
total_amount decimal(12,2)
);
create table Staff(
staff_id varchar(5) primary key not null,
full_name varchar(100) not null,
shift_type varchar(50) not null,
phone varchar(15),
base_salary decimal(10,2),
rating int 
);

insert into FuelTypes values
('F01', 'Xăng A95', 'Petrolimex', 5000.00, 24000.00, 'Available'), 
('F02', 'Xăng E5', 'PV Oil', 3000.00, 22500.00, 'Available'), 
('F03', 'Dầu Diesel', 'Petrolimex', 2000.00, 21000.00, 'Available'), 
('F04', 'Xăng A97', 'SGS', 500.00, 28000.00, 'Out of stock'), 
('F05', 'Dầu Hỏa', 'PV Oil', 1000.00, 19000.00, 'Maintenance') ;
insert into Pumps  values
('P01', 'Khu A1', 'F01', '2025-01-10', 'Digital'), 
('P02', 'Khu A2', 'F02', '2025-01-12', 'Digital'), 
('P03', 'Khu B1', 'F03', '2025-02-15', 'High-Speed'), 
('P04', 'Khu B2', 'F01', '2025-03-01', 'Analog'), 
('P05', 'Khu C1', 'F02', '2025-03-10', 'Digital');
insert into Transactions values
(1, 'P01', 'Nguyễn Văn An', '2025-11-10 08:30:00', 10.50, 252000.00),
(2, 'P03', 'Trần Thị Bình', '2025-11-12 14:00:00', 50.00, 1050000.00), 
(3, 'P05', 'Lê Minh Tâm', '2025-11-15 19:30:00', 5.00, 112500.00), 
(4, 'P01', 'Nguyễn Thu Hà', '2025-12-01 07:45:00', 20.00, 480000.00),
(5, 'P02', 'Phạm Bảo Nam', '2025-12-05 10:20:00', 15.00, 337500.00), 
(6, 'P03', 'Nguyễn Văn An', '2025-12-10 16:15:00', 40.00, 840000.00);
INSERT INTO staff (staff_id, full_name, shift_type, phone, base_salary) 
VALUES 
('S01', 'Nguyễn Hùng Dũng', 'Morning', '0912345678', 8000000.00),
('S02', 'Trần Hoài Nam', 'Afternoon', '0987654321', 8500000.00),
('S03', 'Lê Thu Thủy', 'Night', '0978123456', 9500000.00),
('S04', 'Phạm Minh Tú', 'Morning', '0909876543', 8000000.00),
('S05', 'Hoàng Bảo Long', 'Afternoon', '0911222333', 8500000.00);

-- Cập nhật shift_type của nhân viên 'S02' thành 'Night'.
update staff
set shift_type='Night'
where staff_id='S02';

-- Giảm giá mỗi lít (price_per_liter) đi 2% cho tất cả các loại nhiên liệu của nhà cung cấp 'Petrolimex'.
UPDATE FuelTypes
SET price_per_liter = price_per_liter * 0.98
WHERE supplier = 'Petrolimex';

-- Xóa các giao dịch (Transactions) có số lít bán (liters_sold) nhỏ hơn 10 lít.
delete from Transactions
where liters_sold < 10;

-- Cập nhật status của các loại nhiên liệu có tồn kho (current_stock) dưới 1000 lít thành 'Out of stock'.
update FuelTypes
set status='Out of stock'
where current_stock<1000;

-- Cập nhật customer_name thành 'Khách vãng lai' cho tất cả giao dịch trong tháng 11/2025 mà tên khách hàng đang để trống (NULL). 
UPDATE Transactions
SET customer_name = 'Khách vãng lai'
WHERE customer_name IS NULL 
  AND transation_date >= '2025-11-01' 
  AND transation_date < '2025-12-01';
  
-- Liệt kê các loại nhiên liệu có giá từ 20,000 đến 25,000 VNĐ.
select*from FuelTypes
where price_per_liter>20000
and price_per_liter<=25000;

-- Lấy full_name, phone của nhân viên có họ 'Nguyễn'.
select full_name,phone from Staff 
where full_name like 'Nguyễn%';

-- Hiển thị fuel_name, supplier, sắp xếp theo current_stock giảm dần.
select fuel_name, supplier from FuelTypes 
order by current_stock desc;

-- Lấy ra 3 nhân viên có mức lương cao nhất.
SELECT * FROM Staff 
ORDER BY base_salary DESC 
LIMIT 3;

-- Lấy thông tin giao dịch có số lít bán nằm trong khoảng từ 15 đến 45 lít.
SELECT * FROM Transactions
WHERE liters_sold BETWEEN 15 AND 45;

-- Sắp xếp danh sách nhân viên theo tên (A-Z).
select * from Staff
ORDER BY full_name DESC;

-- Tìm loại xăng/dầu có giá mỗi lít cao nhất
SELECT * FROM FuelTypes 
ORDER BY price_per_liter DESC 
LIMIT 1;



