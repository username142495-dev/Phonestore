create table phone (
    id int identity(1,1) primary key,
    brand nvarchar(100) not null,
    price decimal(10,2),
    rating decimal(2,1),
    description nvarchar(300)
);

insert into phone (brand, price, rating, description)
values 
('Samsung Galaxy S25', 999.9, 4.7, 'Latest Samsung flagship'),
('iPhone 16 Pro', 1199.9, 4.8, 'Apple flagship phone'),
('Xiaomi Note 15', 499.9, 4.3, 'Affordable mid-range phone');

create table store (
    store_id int identity(1,1) primary key,
    store_name nvarchar(100),
    location nvarchar(100)
);

insert into store (store_name, location)
values 
('TechWorld', 'New York'),
('SmartShop', 'London');

create table customer (
    customer_id int identity(1,1) primary key,
    name nvarchar(100),
    email nvarchar(100) unique,
    phone_number nvarchar(20),
    address nvarchar(200)
);

insert into customer (name, email, phone_number, address)
values 
('John Smith', 'john@example.com', '555123456', '123 Main St, New York'),
('Emily Johnson', 'emily@example.com', '555654321', '45 Baker St, London');

create table supplier (
    supplier_id int identity(1,1) primary key,
    name nvarchar(100),
    contact_info nvarchar(200)
);

insert into supplier (name, contact_info)
values 
('Samsung Supplier', 'contact@samsung.com'),
('Apple Supplier', 'contact@apple.com');

create table orders (
    order_id int identity(1,1) primary key,
    customer_id int not null,
    total_amount decimal(10,2),
    foreign key (customer_id) references customer(customer_id)
);

insert into orders (customer_id, total_amount)
values 
(1, 999.9),
(2, 1199.9);

create table orderdetails (
    orderdetail_id int identity(1,1) primary key,
    order_id int not null,
    phone_id int not null,
    quantity int,
    price decimal(10,2),
    foreign key (order_id) references orders(order_id),
    foreign key (phone_id) references phone(id)
);

insert into orderdetails (order_id, phone_id, quantity, price)
values 
(1, 1, 1, 999.9),
(2, 2, 1, 1199.9);

create table employee (
    employee_id int identity(1,1) primary key,
    name nvarchar(100),
    position nvarchar(50),
    store_id int not null,
    foreign key (store_id) references store(store_id)
);

insert into employee (name, position, store_id)
values 
('Michael Brown', 'Manager', 1),
('Sophia Davis', 'Cashier', 2);

create table storeinventory (
    inventory_id int identity(1,1) primary key,
    store_id int not null,
    phone_id int not null,
    in_stock int,
    foreign key (store_id) references store(store_id),
    foreign key (phone_id) references phone(id)
);

insert into storeinventory (store_id, phone_id, in_stock)
values 
(1, 1, 1),
(1, 3, 1),
(2, 2, 0);

create table category (
    category_id int identity(1,1) primary key,
    name nvarchar(100) not null
);

insert into category (name)
values 
('Flagship'),
('Budget'),
('Mid-range');

create table review (
    review_id int identity(1,1) primary key,
    customer_id int not null,
    phone_id int not null,
    rating int check (rating between 1 and 5),
    comment nvarchar(300),
    foreign key (customer_id) references customer(customer_id),
    foreign key (phone_id) references phone(id)
);

insert into review (customer_id, phone_id, rating, comment)
values 
(1, 1, 5, 'Amazing phone, super fast!'),
(2, 2, 4, 'Great camera but a bit pricey.');
