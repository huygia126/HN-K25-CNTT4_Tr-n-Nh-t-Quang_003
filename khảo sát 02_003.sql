create database  FuelManagement;
use  FuelManagement;
create table  FuelTypes (
    fuel_type_id varchar (5) PRIMARY KEY,
    fuel_name varchar(100) not null ,
    supplier varchar(100) not null ,
    current_stock DECIMAL(10,2) not null ,
    price_per_liter DECIMAL(10,2) not null  CHECK (price_per_liter > 0),
    status varchar(20) not null  DEFAULT 'Available'
);
create table Pumps (
    pump_id varchar(5) PRIMARY KEY,
    pump_location varchar(100) not null ,
    fuel_type_id varchar(5) not null ,
    last_maintenance DATE,
    pump_type varchar(50) not null ,
    foreign  key (fuel_type_id) references FuelTypes(fuel_type_id)
);
create table Transactions (
    transaction_id int  primary  key  auto _INCREMEN,
    pump_id varchar(5) not null ,
    customer_name varchar(100),
    transaction_date DATETIME not null ,
    liters_sold decimal(10,2) not null ,
    total_amount decimal (12,2),
    foreign  key  (pump_id) references  Pumps(pump_id)
);
insert  into FuelTypes values 
('F01', 'Xăng A95', 'Petrolimex', 5000.00, 24000.00, 'Available'),
('F02', 'Xăng E5', 'PV Oil', 3000.00, 22500.00, 'Available'),
('F03', 'Dầu Diesel', 'Petrolimex', 2000.00, 21000.00, 'Available'),
('F04', 'Xăng A97', 'SGS', 500.00, 28000.00, 'Out of stock'),
('F05', 'Dầu Hỏa', 'PV Oil', 1000.00, 19000.00, 'Maintenance');
insert  into Pumps values 
('P01', 'Khu A1', 'F01', '2025-01-10', 'Digital'),
('P02', 'Khu A2', 'F02', '2025-01-12', 'Digital'),
('P03', 'Khu B1', 'F03', '2025-02-15', 'High-Speed'),
('P04', 'Khu B2', 'F01', '2025-03-01', 'Analog'),
('P05', 'Khu C1', 'F02', '2025-03-10', 'Digital');
insert  into Transactions (transaction_id, pump_id, customer_name, transaction_date, liters_sold, total_amount) values 
(1, 'P01', 'Nguyễn Văn An', '2025-11-10 08:30:00', 10.50, 252000.00),
(2, 'P03', 'Trần Thị Bình', '2025-11-12 14:00:00', 50.00, 1050000.00),
(3, 'P05', 'Lê Minh Tâm', '2025-11-15 19:30:00', 5.00, 112500.00),
(4, 'P01', 'Nguyễn Thu Hà', '2025-12-01 07:45:00', 20.00, 480000.00),
(5, 'P02', 'Phạm Bảo Nam', '2025-12-05 10:20:00', 15.00, 337500.00),
(6, 'P03', 'Nguyễn Văn An', '2025-12-10 16:15:00', 40.00, 840000.00);
insert  into Staff (staff_id, full_name, shift_type, phone, base_salary) values 
('S01', 'Nguyễn Hùng Dũng', 'Morning', '0912345678', 8000000.00),
('S02', 'Trần Hoài Nam', 'Afternoon', '0987654321', 8500000.00),
('S03', 'Lê Thu Thủy', 'Night', '0978123456', 9500000.00),
('S04', 'Phạm Minh Tú', 'Morning', '0909876543', 8000000.00),
('S05', 'Hoàng Bảo Long', 'Afternoon', '0911222333', 8500000.00);
update  Staff
set  shift_type = 'Night'
where staff_id = 'S02';
update FuelTypes
set  price_per_liter = price_per_liter * 0.98
where  supplier = 'Petrolimex';
delete from  Transactions
where  liters_sold < 10;
update  FuelTypes
set  status = 'Out of stock'
where  current_stock < 1000;
update  Transactions
set  customer_name = 'Khách vãng lai'
where  customer_name IS NULL
  and transaction_date between  '2025-11-01' and  '2025-11-30 23:59:59';