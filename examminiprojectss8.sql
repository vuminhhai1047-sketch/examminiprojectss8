

create database BookStoreDB;
use BookStoreDB;


-- drop database BookStoreDB;


create table category (
	category_id int auto_increment primary key,
    category_name varchar(100) not null ,
    description varchar(255)
);


create table book (
	book_id int auto_increment primary key,
    title varchar(150) not null,
    status int default 1,
    publish_date date,
    price decimal(10,2) check(price > 0 ),
    category_id int,
    foreign key (category_id) references category(category_id)
);


create table bookOrder (
	order_id int auto_increment primary key,
    customer_name varchar(100) not null,
    book_id int,
    foreign key (book_id) references book(book_id),
    order_date date default(current_date),
    delivery_date date
);


alter table book
add column author_name varchar(100) not null;


alter table bookOrder
modify customer_name varchar(200);


alter table bookOrder
add constraint chk check(delivery_date > order_date);


INSERT INTO category (category_name , description)
values ( 'IT & Tech ', 'Sách lập trình'),
		( 'Business' , 'Sách kinh doanh'),
         ('Novel' , 'Tiểu thuyết');


INSERT INTO book (title , status , publish_date, price, category_id , author_name)
values ('Clean Code' , 1 , '2020-05-10' , 500000 , 1 , 'Robert C. Martin'),
		('Đắc nhân tâm' , 0 , '2018-08-20' , 150000 , 2 , 'Robert C. Martin'),
        ('Clean Code' , 1 , '2020-05-10' , 350000 , 1 , 'Robert C. Martin'),
        ('Clean Code' , 1 , '2020-05-10' , 120000 , 3 , 'Robert C. Martin');
        
        
INSERT INTO bookOrder( customer_name , book_id , order_date, delivery_date)
values ( 'Nguyen Hai Nam' , 1 , '2025-01-10' , '2025-01-15'),
		( 'Tran Bao Ngoc' , 3 , '2025-02-05' , '2025-02-10'),
         ( 'Nguyen Hai Nam' , 4 , '2025-03-12' , null );
         
         
         
update book
set price = price + 50000
where category_id = 1;

set SQL_SAFE_UPDATES = 1;
set SQL_SAFE_UPDATES = 0;

update bookOrder 
set delivery_date = '2025-12-31'
where delivery_date is null;
         


delete from bookOrder 
where order_date < '2025-02-01';


select title , author_name,
	case 
		when status = 1 then 'Còn hàng'
        when status = 0 then 'Hết hàng'
        else 'Không xác định'
	end as status_name
from book;




select upper(title),
		floor((current_date() - publish_date)/365/24) as total_year
from book;
        

select title, price , category_name 
from book b
inner join category c
on b.category_id = c.category_id;



select title, price 
from book 
order by price desc
limit 2;



select author_name , title , count(book_id)
from book
group by category_id
having count(book_id) > 2;



