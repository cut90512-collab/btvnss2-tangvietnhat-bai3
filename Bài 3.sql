-- các cột sử dụng trong bài: order_id,Date_order,Sum_price,Customer_id,Customer_name,Customer_email,Customer_age
-- các kiểu dữ liệu tương ứng : int,varchar,date
-- ràng buộc cần thiết: primary key,not null,check,foreign key
use baitap;
create table CUSTOMER (
	Customer_id int primary key auto_increment,
    Customer_name nvarchar(200) not null,
    Customer_email varchar(200) not null,
    Customer_age int check(Customer_age > 0)
);
create table Orders (
	order_id int primary key auto_increment,
    Date_order date,
    Sum_price  int not null,
    Customer_id int,
    foreign key (Customer_id) references CUSTOMER (Customer_id)
);