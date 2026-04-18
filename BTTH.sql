create database session3_csdl;

use session3_csdl;

create table products (
	product_id char(3),
    product_name varchar(100) not null unique,
    product_size enum('L','M','S','XL','XXL'),
    product_price decimal (10,2) check(product_price >=0) not null,
    primary key (product_id)
);

insert into products(product_id, product_name, product_size, product_price)
values ('P01','Áo sơ mi trắng','L',250000),
	   ('P02','Quần Jean xanh','M',450000),
	   ('P03','Áo thun Basic','XL',150000);
       
update products
set product_price = 400000
where product_id = 'P02';

update products
set product_price = product_price * 1.1;

delete from products
where product_id = 'P03';

select * from products;

select product_name, product_size
from products;

select * from products
where product_price > 300000;