#1. Create the E-commerce database.

create database ecommerce;
use ecommerce;

#2. Create the users table with all constraints.
create table users(user_id tinyint primary key, user_name varchar(30) not null, user_email varchar(50) unique not null, user_phone bigint, user_city varchar(20), account_status varchar(15) default 'Active', created_at datetime not null);

#3. Create the products table with CHECK constraints.
create table products(product_id tinyint primary key, product_name varchar(30) not null, category varchar(20), price int check (price >= 0), stock int check (stock >= 0), product_status varchar(20) default 'Availabel');

#4. Create the orders table with foreign key.
create table orders(order_id tinyint primary key, user_id tinyint not null,FOREIGN KEY (user_id) references users(user_id),order_date date NOT NULL, order_status varchar(20) DEFAULT 'Pending', total_amount int CHECK (total_amount >= 0));

#5. Create the order_items table with foreign keys.
create table order_item(item_id tinyint PRIMARY KEY, order_id tinyint not null, FOREIGN KEY (order_id) references orders(order_id), product_id tinyint not null, FOREIGN KEY (product_id) references products(product_id), quantity int CHECK (quantity > 0), price_at_purchase int CHECK (price_at_purchase >= 0));

#6. Create the payments table with UNIQUE order_id
create table payments(payment_id tinyint primary key, order_id tinyint unique, foreign key (order_id) references orders(order_id), payment_method varchar(20), payment_status varchar(20) default "Pending", payment_date date);

#7. Add a new column user_address to the users table.
alter table users add user_address text;

#8. Modify product_name size to 150.
alter table products modify product_name varchar(150);

#9. Drop column product_status.
alter table products drop column product_status;

#10. Delete the payments table.
drop table payments;

#11. Insert 5 users.
insert into users(user_id,user_name,user_email,user_phone,user_city,account_status,created_at) values
(1, "Neha","neha123@gmail.com",7854120369,"Pune","Active","2024-05-20 14:00:00"),
(2, "Vaishnavi", "vaishanvip@gmail.com", 9632145875, "Mumbai", "Inactive", "2024-12-25 12:00:00"),
(3, "Sneha", "snehak12@gmail.com", 7856321459, "Bangalore", "Active", "2025-02-03 15:00:00"),
(4, "Harshita", "harshita70@gmail.com", 8521456320, "Mumbai", "Inactive", "2025-01-01 19:00:00"),
(5, "Shubhangi", "shubhangi@gmail.com", 9632104587, "Pune", "Active", "2024-12-25 16:00:00");

insert into users(user_id,user_name,user_email,user_phone,user_city,account_status,created_at) values
(6, "Ashwini","ashwini123@gmail.com",7854185169,"Pune","Active","2023-05-20 14:00:00"),
(7, "Vishaka", "vishakap@gmail.com", 9632455875, "Mumbai", "Inactive", "2023-12-25 12:00:00"),
(8, "Anjali", "anjali12@gmail.com", 7810021459, "Bangalore", "Active", "2023-02-03 15:00:00");

#12. Insert 5 products.
insert into products(product_id,product_name,category,price,stock) values
(101, "Laptop", "Electronics", 55000, 500),
(102, "Shirts", "Fashion", 1000, 1000),
(103, "Football", "Sports", 800, 800),
(104, "Headphones", "Electronics", 1200, 1500),
(105, "Kurtis", "Fashion", 900,  2000);

insert into products(product_id,product_name,category,price,stock) values
(106, "Smart phones", "Electronics", 55000, 500),
(107, "T-Shirts", "Fashion", 1000, 1000),
(108, "Cricket Bat", "Sports", 800, 800),
(109, "Smartwatch", "Electronics", 1200, 1500),
(110, "Bracelet", "Fashion", 900,  2000);

#13. Insert 5 orders.
insert into orders(order_id, user_id, order_date, order_status, total_amount) values
(01, 1, "2023-06-25", "Delivered", 5000),
(02, 2, "2024-05-23", "Pending", 2000),
(03, 3, "2024-12-02", "Shipped", 1500),
(04, 4, "2025-02-23", "Delivered", 8000),
(05, 5, "2025-11-08", "Shipped", 2000);

insert into orders(order_id, user_id, order_date, order_status, total_amount) values
(06, 6, "2025-11-25", "Pending", 5000),
(07, 7, "2025-11-23", "Pending", 2000);

#14. Insert order_items for 3 orders.
insert into order_item(item_id,order_id,product_id,quantity,price_at_purchase) values
(001, 01, 102, 5, 1000),
(002, 02, 103, 2, 800),
(003, 03, 105, 2, 900);

#15. Insert payment details.
insert into payments(payment_id,order_id,payment_method,payment_status,payment_date) values
(0001, 01, "Online", "Complete", "2023-06-25"),
(0002, 02, "Cash", "Complete", "2024-05-30"),
(0003, 03, "Cash", "Complete", "2024-12-02");

insert into payments(payment_id,order_id,payment_method,payment_status,payment_date) values
(0004, 06, "Cash", "Pending", "2025-12-02"),
(0005, 07, "Cash", "Pending", "2025-11-30");

#16. Update stock of a product.
update products set stock = 800 where product_id = 101;
update products set stock = 1200 where product_id = 102;
update products set stock = 1000 where product_id = 103;
update products set stock = 1800 where product_id = 104;
update products set stock = 2500 where product_id = 105;

#17. Update order status.
update orders set order_status = "Completed" where order_id = 02;
update orders set order_status = "Completed" where order_id = 03;
update orders set order_status = "Completed" where order_id = 05;

#18. Delete inactive user.
delete from users
where account_status = "inactive";

#19. Delete products with stock 0.
delete from products
where stock = 0;

#20. Update payment_status to Completed.
update payments set payment_status = "Completed" where payment_id = 0001;
update payments set payment_status = "Completed" where payment_id = 0002;
update payments set payment_status = "Completed" where payment_id = 0003;

#21. Retrieve users from Mumbai.
select * from users where user_city = "Mumbai";

#22. Fetch products priced between 500 and 2000.
select * from products 
where price between 500 and 2000;

#23. Retrieve distinct categories.
select distinct category from products;

#24. List orders from 2024.
select * from orders where order_date between "2024-01-01" and "2024-12-31";

#25. Display inactive users.
select * from users where account_status = "inactive";

#26. Fetch total_amount NOT BETWEEN 1000 AND 5000.
select * from orders where total_amount not between 1000 and 5000;

#27. List top 5 expensive products.
select * from products
order by price desc
limit 5;

#28. Display next 5 products using LIMIT OFFSET.
select * from products
limit 5 offset 5;

#29. Categories with more than 2 products.
select category,count(*)
from products
group by category
having count(*) >= 2;

#30. Count orders per order_status.
select order_status,count(*)
from orders
group by order_status;

#31. Orders with status Pending or Shipped.
select * from orders
where order_status = "Pending" or "Shipped";

#32. Products NOT IN Electronics and Fashion.
select * from products where category not in ("Electronics", "Fashion");

#33. Users created before 2023.
select * from users
where created_at < "2023-01-01";

#34. Pending payments.
select * from payments where payment_status = "Pending";

#35. Products sorted by stock desc.
select * from products
order by stock desc;

#36. Category-wise average price.
select category,avg(price)
from products
group by category;

#37. Cities with more than 1 user.
select user_city,count(*)
from users
group by user_city
having count(*) > 1;

#38. Orders >= 5000 and Delivered.
select * from orders
where total_amount >= 5000 and
order_status = "Delivered";

#39. Products starting with A or B.


#40. Categories with total stock > 100.
select category,sum(stock)
from products
group by category
having sum(stock) > 100;

#41. Grant SELECT to analytics_user.
create user 'analytics_user@localhost' identified by 'ecommerce123';
grant select on users to 'analytics_user@localhost';

grant insert on users to 'analytics_user@localhost';

#42. Revoke INSERT from analytics_user.
revoke insert on users from 'analytics_user@localhost';

#43. Grant UPDATE on products to inventory_team.
create user 'inventory_team@localhost' identified by 'inventory123';

grant update on products to 'inventory_team@localhost';

#44. Revoke all permissions from temp_user.
create user 'temp_user@localhost' identified by 'user123';
grant all on users to 'temp_user@localhost';

revoke all on users from 'temp_user@localhost';

#45. Grant all privileges on orders to order_manager.
create user 'order_manager@localhost' identified by 'order123';

grant all  on orders to 'order_manager@localhost';

#46. Start a transaction for new order and payment.
insert into order_item(item_id,order_id,product_id,quantity,price_at_purchase) values
(004, 04, 106, 1, 56000);


#47. Commit the transaction.
insert into order_item(item_id,order_id,product_id,quantity,price_at_purchase) values
(006, 06, 108, 2, 2000);
commit;

#48. Rollback transaction if order_items fails.



#49. Use SAVEPOINT before updating stock.
savepoint ecommerce_save_point;

#50. Commit multiple updates.
update products set stock = 1000 where product_id = 106;
update products set stock = 1200 where product_id = 107;
update products set stock = 1000 where product_id = 108;
commit;


INSERT INTO users (user_id, user_name, user_email, user_phone, user_city, account_status, created_at, user_address) VALUES
(9,  'Atharv Joshi', 'atharv.joshi9@example.com', '9876500009', 'Pune', 'active', '2023-01-13', 'Kothrud'),
(10, 'Kabir Gupta', 'kabir.gupta10@example.com', '9876500010', 'Jaipur', 'inactive', '2023-01-14', 'Malviya Nagar'),
(11, 'Ananya Sharma', 'ananya.sharma11@example.com', '9876500011', 'Indore', 'active', '2023-01-15', 'Vijay Nagar'),
(12, 'Diya Singh', 'diya.singh12@example.com', '9876500012', 'Bhopal', 'active', '2023-01-16', 'Arera Colony'),
(13, 'Myra Mehta', 'myra.mehta13@example.com', '9876500013', 'Surat', 'inactive', '2023-01-17', 'Adajan'),
(14, 'Sara Shah', 'sara.shah14@example.com', '9876500014', 'Delhi', 'active', '2023-01-18', 'Dwarka Sector 11'),
(15, 'Iraa Jain', 'iraa.jain15@example.com', '9876500015', 'Nagpur', 'active', '2023-01-19', 'Dharampeth'),
(16, 'Aadhya Pandey', 'aadhya.pandey16@example.com', '9876500016', 'Delhi', 'active', '2023-01-20', 'Lajpat Nagar'),
(17, 'Pari Tripathi', 'pari.tripathi17@example.com', '9876500017', 'Mumbai', 'inactive', '2023-01-21', 'Andheri West'),
(18, 'Nitya Chatterjee', 'nitya.chatterjee18@example.com', '9876500018', 'Kolkata', 'active', '2023-01-22', 'Behala'),
(19, 'Saanvi Banerjee', 'saanvi.banerjee19@example.com', '9876500019', 'Mumbai', 'inactive', '2023-01-23', 'Bandra East'),
(20, 'Prisha Ghosh', 'prisha.ghosh20@example.com', '9876500020', 'Mumbai', 'active', '2023-01-24', 'Powai'),
(21, 'Rohan Kulkarni', 'rohan.kulkarni21@example.com', '9876500021', 'Pune', 'active', '2023-01-25', 'Viman Nagar'),
(22, 'Shivansh Jadhav', 'shivansh.jadhav22@example.com', '9876500022', 'Nashik', 'inactive', '2023-01-26', 'Gangapur Road'),
(23, 'Yug Chavan', 'yug.chavan23@example.com', '9876500023', 'Mumbai', 'active', '2024-01-27', 'Hiranandani Estate'),
(24, 'Shaurya Pawar', 'shaurya.pawar24@example.com', '9876500024', 'Solapur', 'active', '2024-01-28', 'Hotgi Road'),
(25, 'Dev Katkar', 'dev.katkar25@example.com', '9876500025', 'Kolhapur', 'inactive', '2024-01-29', 'Rajaram Puri'),
(26, 'Harsh Vyas', 'harsh.vyas26@example.com', '9876500026', 'Pune', 'active', '2024-01-30', 'Kharadi'),
(27, 'Om Makwana', 'om.makwana27@example.com', '9876500027', 'Delhi', 'active', '2024-01-31', 'Karol Bagh'),
(28, 'Kian Rathod', 'kian.rathod28@example.com', '9876500028', 'Jaipur', 'active', '2024-02-01', 'Fatehpura'),
(29, 'Viraj Parmar', 'viraj.parmar29@example.com', '9876500029', 'Nashik', 'inactive', '2024-02-02', 'Panchavati'),
(30, 'Anshul Yadav', 'anshul.yadav30@example.com', '9876500030', 'Nagpur', 'active', '2024-02-03', 'Swaroop Nagar'),
(31, 'Siddharth Chauhan', 'sid.chauhan31@example.com', '9876500031', 'Nashik', 'active', '2024-02-04', 'Shastri Nagar'),
(32, 'Laksh Malhotra', 'laksh.malhotra32@example.com', '9876500032', 'Kolhapur', 'active', '2024-02-05', 'Shahupuri'),
(33, 'Kartik Bansal', 'kartik.bansal33@example.com', '9876500033', 'Pune', 'inactive', '2024-02-06', 'Koregaon Park'),
(34, 'Aman Grover', 'aman.grover34@example.com', '9876500034', 'Mumbai', 'active', '2024-02-07', 'Colaba'),
(35, 'Tanish Khanna', 'tanish.khanna35@example.com', '9876500035', 'Delhi', 'inactive', '2024-02-08', 'Greater Kailash'),
(36, 'Rehan Suri', 'rehan.suri36@example.com', '9876500036', 'Jaipur', 'active', '2024-02-09', 'Model Town'),
(37, 'Yashdeep Arora', 'yashdeep.arora37@example.com', '9876500037', 'Solapur', 'active', '2025-02-10', 'Siddheshwar Peth'),
(38, 'Ayush Oberoi', 'ayush.oberoi38@example.com', '9876500038', 'Chennai', 'active', '2025-02-11', 'Adyar'),
(39, 'Hrithik Sengar', 'hrithik.sengar39@example.com', '9876500039', 'Chennai', 'inactive', '2025-02-12', 'T Nagar'),
(40, 'Varun Rawat', 'varun.rawat40@example.com', '9876500040', 'Bangalore', 'active', '2025-02-13', 'Whitefield'),
(41, 'Manav Negi', 'manav.negi41@example.com', '9876500041', 'Bangalore', 'active', '2025-02-14', 'Indiranagar'),
(42, 'Tara Thakur', 'tara.thakur42@example.com', '9876500042', 'Mangalore', 'inactive', '2025-02-15', 'Kadri'),
(43, 'Arnav Rana', 'arnav.rana43@example.com', '9876500043', 'Indore', 'active', '2025-02-16', 'Gandhi Nagar'),
(44, 'Rudra Kaul', 'rudra.kaul44@example.com', '9876500044', 'Indore', 'active', '2025-02-17', 'Rajwada'),
(45, 'Kabir Mir', 'kabir.mir45@example.com', '9876500045', 'Bangalore', 'inactive', '2025-02-18', 'Koramangala'),
(46, 'Shlok Bhat', 'shlok.bhat46@example.com', '9876500046', 'Mangalore', 'active', '2025-02-19', 'Bejai'),
(47, 'Daksh Shetty', 'daksh.shetty47@example.com', '9876500047', 'Bangalore', 'active', '2025-02-20', 'Jayanagar'),
(48, 'Advait Gowda', 'advait.gowda48@example.com', '9876500048', 'Bangalore', 'active', '2025-02-21', 'Basavanagudi'),
(49, 'Charan Rao', 'charan.rao49@example.com', '9876500049', 'Mangalore', 'inactive', '2025-02-22', 'Bendoorwell'),
(50, 'Rithvik Shekar', 'rithvik.shekar50@example.com', '9876500050', 'Mangalore', 'active', '2025-02-23', 'Mangaladevi Temple Road');

insert into products(product_id,product_name,category,price,stock) values
(111, 'Sony XM5', 'Headphones', 29999, 35),
(112, 'Boat 550', 'Headphones', 1999, 80),
(113, 'JBL 760', 'Headphones', 7999, 45),
(114, 'Senn 400S', 'Headphones', 4999, 28),
(115, 'Buds Air 3', 'Headphones', 5699, 60),
(116, 'LG 55 TV', 'Television', 52999, 12),
(117, 'Samsung 43 TV', 'Television', 37999, 20),
(118, 'Sony 65 TV', 'Television', 114999, 7),
(119, 'Mi 50 TV', 'Television', 32999, 25),
(120, 'OnePlus 55 TV', 'Television', 59999, 9),
(121, 'Bosch 7kg', 'Home Appliances', 26999, 14),
(122, 'LG 8kg', 'Home Appliances', 31999, 10),
(123, 'Samsung 253L', 'Home Appliances', 23999, 16),
(124, 'Whirlpool 190L', 'Home Appliances', 15499, 22),
(125, 'IFB 25L', 'Home Appliances', 12499, 18),
(126, 'Nike Pegasus', 'Footwear', 8999, 35),
(127, 'Adidas Ultra', 'Footwear', 15999, 25),
(128, 'Puma Run', 'Footwear', 4999, 50),
(129, 'Woodland Boot', 'Footwear', 6499, 32),
(130, 'Reebok Train', 'Footwear', 3799, 40),
(131, 'Fastrack Watch', 'Accessories', 2299, 55),
(132, 'Titan Smart', 'Accessories', 8999, 30),
(133, 'G-Shock', 'Accessories', 9999, 20),
(134, 'Noise Pro', 'Accessories', 3499, 70),
(135, 'Boat Storm', 'Accessories', 2499, 65),
(136, 'Predator 27', 'Computer Accessories', 22999, 12),
(137, 'MX Master 3', 'Computer Accessories', 8999, 25),
(138, 'Dell Keyboard', 'Computer Accessories', 2499, 40),
(139, 'HP 22 Monitor', 'Computer Accessories', 8999, 22),
(140, 'Z213 Speaker', 'Computer Accessories', 2299, 35),
(141, 'Mi Power 20k', 'Electronics', 1999, 90),
(142, 'Philips Trim', 'Electronics', 1499, 75),
(143, 'Canon 1500D', 'Electronics', 39999, 12),
(144, 'GoPro 10', 'Electronics', 48999, 8),
(145, 'Echo Dot', 'Electronics', 4499, 50),
(146, 'Milton Bottle', 'Kitchenware', 1299, 40),
(147, 'Prestige Tawa', 'Kitchenware', 899, 35),
(148, 'Hawkins 5L', 'Kitchenware', 2599, 30),
(149, 'Pigeon Mixer', 'Kitchenware', 2999, 28),
(150, 'Borosil Lunch', 'Kitchenware', 999, 50);

alter table products modify product_id smallint;
alter table order_item modify product_id smallint;