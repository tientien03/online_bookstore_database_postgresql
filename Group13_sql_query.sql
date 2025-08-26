create table members(
	memberid varchar(6) NOT NULL Primary Key,
	username varchar(20) not null,
	password varchar(20) not null,
	name 	 varchar(30) not null,
	email	 varchar(30),
	Shippingaddress varchar(60) not null
);

Insert into members(memberid,username,password,name,email,shippingaddress)
values 
('M001','meimei11230','mm11230','Lee Mei Mei','meimei1123@hotmail.com','127,Jalan ABC,41060,Klang,Selangor.'),
('M002','alice_li3w','alice112233','Alice Liew','aliceliew99@gmail.com','66,Jalan TPM,50060,Kuala Lumpur.'),
('M003','georg3_112','george_110','George Ng','george110ng@tmail.com','99,Jalan Hang Tuah,70070,Melaka.'),
('M004','danlee23','dannnyleee2233','Danny Lee','dannie88@gmail.com','89,Taman Sentosa,40060,Klang, Selangor.'),
('M005','ivytan327','1980ivytan0327','Ivy Tan','ivytan0327@ymail.com','144,Jalan Seapark,81100, Muar, Johor.'),
('M006','joannnnalee','jojo1010lee','Joanna Lee','joannaleee@cmail.com','58,Jalan Meru, 41050,Klang,Selangor.'),
('M007','cici_33','ciciisme8899','Cici Wong','cicicici89@gmail.com','70,Jalan SS2, 46700,Subang,Selangor.'),
('M008','lewis44lee','lewisloveferarri44','Lewis Lee','lewis44@hmail.com','96,Taman Johan,19900,Bayan Lepas,Penang.'),
('M009','charlesslimm','charles0099','Charles Lim','charleslim9900@hotmail.com','76,Jalan Aman,21600,Kuantan,Pahang.'),
('M010','norris04w0ng','mcnorris1122','Norris Wong','norrisisme@gmail.com','998,Jalan Chuping, 02500,Kangar,Perlis.');

create table publishers(
	publisherid varchar(5) not null primary key,
	name varchar(30) not null,
	phone_number varchar(20),
	email varchar(50)
);

insert into publishers(publisherid,name,phone_number,email)
values
('P01','Emerald Publishing','012-345678','contact@emaraldpublishing.com'),
('P02','Penguin Random House','013-7788996','contact@penguinrandomhouse.com'),
('P03','HarperCollins','03-55667788','contact@harpercollins.com'),
('P04','Wellness Publishers','016-0788990','contact@wellnesspublisher.com'),
('P05','Bloomsbury Publishing','017-8887799','contact@bloomsburypublishing.com'),
('P06','Stellar Books','013-77668844','contact@stellarbooks.com'),
('P07','Scholastic Inc.','012-66778899','contact@scholastic.com'),
('P08','Noir Press','016-88990001','contact@noirpress.com'),
('P09','Oxford University Press','017-67799221','contact@oxforduniversitypress.com'),
('P10','Routledge','019-66775588','contact@routledge.com');

CREATE TABLE books(
	bookid varchar(5) not null primary key,
	title varchar(50) not null,
	author varchar(20),
	genre varchar(20),
	price decimal(10,2) not null,
	stock int,
	publisherid varchar(5),
	foreign key (publisherid) references publishers(publisherid)
);

insert into books(bookid,title,author,genre,price,stock,publisherid)
values
('B01','The Enchanted Forest','John Doe','Fantasy','65.00','120','P01'),
('B02','Space Odyssey','Jane Smith','Science Fiction','75.00','200','P06'),
('B03','Mystery of the Old Mansion','Alice Johnson','Mystery','55.00','150','P02'),
('B04','Healthy Living Guide','Michael Brown','Health & Wellness','100.00','80','P04'),
('B05','Tales of the Ancient Kingdom','John Doe','Fantasy','75.00','130','P01'),
('B06','Journey to Mars','Jane Smith','Science Fiction','120.00','220','P06'),
('B07','The Hidden Clue','Alice Johnson','Mystery','55.00','160','P02'),
('B08','Yoga for Beginners','Michael Brown','Health & Wellness','95.00','90','P04'),
('B09','The Dragons Quest','John Doe','Fantasy','65.00','140','P01'),
('B10','Beyond the Stars','Jane Smith','Science Fiction','100.00','230','P06');

create table ratingreview(
	reviewid varchar(5) not null primary key,
	memberid varchar(8) not null,
	bookid varchar(5) not null,
	rating decimal(5,1) check (rating between 1 and 5),
	reviewtext varchar (1000),
	foreign key (memberid)references members(memberid),
	foreign key (bookid) references books(bookid)
);

insert into ratingreview(reviewid,memberid,bookid,rating,reviewtext)
values
('R001','M003','B02','4.5',null),
('R002','M001','B01','5','Interesting story plot !'),
('R003','M010','B07','3',null),
('R004','M003','B05','2.5','Good writing, but boring story plot.'),
('R005','M003','B01','4.5','Love character and the story.'),
('R006','M005','B02','5','Interesting science facts.'),
('R007','M007','B03','5','This is a must-read for any mystery lover!'),
('R008','M008','B09','3',null),
('R009','M001','B02','3','This is a must-read for any space enthusiatics!'),
('R010','M002','B01','4.5',null);

create table shoppingcart(
	shoppingcartid 	varchar(10) NOT NULL PRIMARY KEY,
	memberid		varchar(5) NOT NULL,
	foreign key (memberid) references members(memberid)
);

insert into shoppingcart(shoppingcartid,memberid)
values
('SC01','M001'),
('SC02','M002'),
('SC03','M003'), 
('SC04','M004'),
('SC05','M005'),
('SC06','M006'),
('SC07','M007'), 
('SC08','M008'),
('SC09','M009'), 
('SC10','M010');

create table shoppingcartitem(
	shoppingcartid 	varchar(10) NOT NULL,
	bookid			varchar(5) NOT NULL,
	Quantity		int,
	Amount			decimal(10,2),
	foreign key (shoppingcartid) references shoppingcart(shoppingcartid),
	foreign key (bookid) references books(bookid)
);
Insert into shoppingcartitem(shoppingcartid,bookid,quantity,amount)
values
('SC01','B02','1','75.00'),
('SC01','B03','2','110.00'),
('SC02','B01','1','65.00'), 
('SC03','B04','3','300.00'),
('SC04','B09','2','130.00'),
('SC05','B06','3','360.00'),
('SC05','B04','1','100.00'), 
('SC05','B01','1','65.00'),
('SC06','B10','2','200.00'), 
('SC06','B05','1','75.00');

create table employee(
	employeeid varchar(10) not null primary key,
	name 	   varchar(30),
	email 	   varchar(50),
	position   varchar(30)
);
insert into employee(employeeid,name,email,position)
values
('E001','Cassey Wong','cassey.wong@amail.com','Online sales Assistance'),
('E002','Yap Lily','lily.yap@amail.com','Manager'),
('E003','June Alicia','june.alicia@amail.com','Online sales Assistance'),
('E004','Jay Liew','jay.liew@rmail.com','HR Specialist'),
('E005','David Tan','david.tan@amail.com','Sales Assistance'),
('E006','Emily Ng','emily.ng@amail.com','Sales Executive'),
('E007','Felix Lee','felix.lee@amail.com','Product Manager'),
('E008','Grace Lim','grace.lim@amail.com','IT Support engineer'),
('E009','Henry Chia','henry.chia@amail.com','Finance Analyst'),
('E010','Isabelle Tan','isabelle.tan@amail.com','Online sales Assistance');

create table orders(
	orderid			varchar (10) not null primary key,
	shoppingcartid 	varchar(10) not null,
	orderdate		date,
	totalamount 	decimal(10,2),
	employeeid 		varchar(10),
	receiptno		varchar(10) unique,
	foreign key (shoppingcartid) references shoppingcart(shoppingcartid),
	foreign key (employeeid) references employee(employeeid)
);
Insert Into orders(orderid,shoppingcartid,orderdate,totalamount,employeeid,receiptno)
values
('OR01','SC01','4/6/2024','130','E001','RN01'),
('OR02','SC02','5/6/2024','150','E003','RN02'),
('OR03','SC01','7/6/2024','55','E010','RN03'),
('OR04','SC03','5/6/2024','300','E003','RN04'),
('OR05','SC05','6/6/2024','130','E010','RN05'),
('OR06','SC03','8/6/2024','55','E001','RN06'),
('OR07','SC06','4/6/2024','95','E003','RN07'),
('OR08','SC04','10/6/2024','100','E010','RN08'),
('OR09','SC02','9/6/2024','130','E003','RN09'),
('OR10','SC03','4/6/2024','230','E001','RN10');

create table orderitems(
	orderid 	varchar(10), 
	bookid 		varchar(5),
	quantity	int,
	Amount		decimal(10,2),
	foreign key (orderid) references orders(orderid),
	foreign key (bookid) references books(bookid)
);

insert into orderitems(orderid,bookid,quantity,amount)
values
('OR01','B02','1','75.00'),
('OR01','B03','1','55.00'),
('OR02','B05','2','150.00'), 
('OR03','B07','1','55.00'),
('OR04','B04','3','300.00'), 
('OR05','B01','2','130.00'),
('OR06','B03','1','55.00'),
('OR07','B08','1','95.00'), 
('OR08','B10','1','100.00'), 
('OR09','B09','2','130.00'),
('OR10','B01','1','65.00 '),
('OR10','B03','3','165.00' );

create table payment(
	paymentid varchar(5)not null primary key,
	orderid varchar(10) not null,
	paymentdate date,
	merchantname varchar(30),
	foreign key (orderid) references orders(orderid)
);
insert into payment(paymentid,orderid,paymentdate,merchantname)
values
('P02','OR01','4/6/2024','Maybank'),
('P06','OR02','5/6/2024','CIMB BANK'),
('P01','OR03','7/6/2024','Maybank'),
('P04','OR04','5/6/2024','UOB BANK'),
('P05','OR05','6/6/2024','HSBC Bank'),
('P03','OR06','8/6/2024','UOB BANK'),
('P07','OR07','4/6/2024','Maybank'),
('P08','OR08','10/6/2024','UOB BANK'),
('P09','OR09','9/6/2024','CIMB BANK'),
('P10','OR10','4/6/2024','UOB BANK');

create table delivery(
	deliveryid		varchar(10) not null primary key,
	orderid			varchar(10),
	status			varchar(20),
	deliverydate	date,
	foreign key (orderid) references orders(orderid)
);
insert into delivery(deliveryid,orderid,status,deliverydate)
values
('D01','OR01','Pending', NULL),
('D02','OR02','Delivered','5 June 2024'),
('D03','OR03','Delivered','11 June 2024'),
('D04','OR04','Pending', NULL),
('D05','OR05','Pending',NULL),
('D06','OR06','Delivered','12 June 2024'),
('D07','OR07','Delivered','10 June 2024'),
('D08','OR08','Delivered','14 June 2024'),
('D09','OR09','Pending',NULL),
('D10','OR10','Pending',NULL);

select * from members
select * from books
order by publisherid asc
select * from publishers
select * from ratingreview
select * from shoppingcart
select * from employee
select * from orders
select * from shoppingcartitem
select * from orderitems
select * from delivery

--STUDENT 1--
--a--
select members.memberid, members.username, books.bookid, books.title
from members
join shoppingcart on members.memberid = shoppingcart.memberid
join shoppingcartitem on shoppingcartitem.shoppingcartid = shoppingcart.shoppingcartid
join books on shoppingcartitem.bookid =books.bookid
--b--
with avgratings as (
select bookid,avg(rating) as avgrating
from ratingreview
group by bookid)

select books.bookid, books.title, avgratings.avgrating
from books
join avgratings on books.bookid = avgratings.bookid
where avgratings.avgrating = (select max(avgrating) from avgratings)
--c--
select publishers.publisherid, publishers.name, count(books.bookid) as noofbook
from publishers
join books on publishers.publisherid = books.publisherid
group by publishers.publisherid, publishers.name

--STUDENT 2--
--a--
select members.memberid, members.name,count(ratingreview.memberid) as totalnumberfeedbacks
from members
left join ratingreview on ratingreview.memberid = members.memberid
group by members.memberid,members.name
order by memberid asc;
--b--
select publishers.publisherid, publishers.name, count(books.bookid) as mostnumberofbookpublished
from publishers
join books on books.publisherid = publishers.publisherid
group by publishers.publisherid, publishers.name
order by mostnumberofbookpublished desc
limit 1;
--c--
select publishers.publisherid, publishers.name, sum(books.stock) as totalbooksordered
from publishers
left join books on books.publisherid = publishers.publisherid
group by
	publishers.publisherid,publishers.name
order by publisherid asc;

--STUDENT 3--
--a--
SELECT genre
FROM books
WHERE stock =(SELECT MAx(stock)FROM books)
--b--
SELECT books.bookid,books.title,SUM (orderitems.quantity) as totalquantitysold
FROM books
JOIN orderitems ON books.bookid = orderitems.bookid
GROUP BY books.bookid, books.title
ORDER BY totalquantitysold DESC
LIMIT 1; 
--c--
WITH MemberSpending as (SELECT members.memberid,members.name, SUM (orders.totalamount) as totalspent
FROM orders
JOIN shoppingcart ON orders.shoppingcartid = shoppingcart.shoppingcartid
JOIN members ON shoppingcart.memberid = members.memberid
GROUP BY members.memberid, members.name 
)
SELECT memberid,name,totalspent
FROM MemberSpending
WHERE totalspent = (SELECT MAX(totalspent)FROM MemberSpending)

--STUDENT 4--
--a--
SELECT members.memberid, members.username, members.name
FROM members
LEFT JOIN shoppingcart ON members.memberid = shoppingcart.memberid
LEFT JOIN orders ON shoppingcart.shoppingcartid= orders.shoppingcartid
WHERE orders.orderid IS NULL;
--b--
SELECT members.name, books.title, delivery.status, orders.orderid
FROM orders
JOIN shoppingcart ON orders.shoppingcartid = shoppingcart.shoppingcartid
JOIN members ON shoppingcart.memberid = members.memberid
JOIN orderitems ON orders.orderid = orderitems.orderid
JOIN books ON orderitems.bookid = books.bookid
JOIN delivery ON orders.orderid = delivery.orderid
WHERE delivery.status = 'Pending';
--c--
SELECT members.memberid, members.name, COUNT(orders.orderid)
FROM members
JOIN shoppingcart ON members.memberid = shoppingcart.memberid
JOIN orders ON shoppingcart.shoppingcartid = orders.shoppingcartid
GROUP BY members.memberid, members.name
HAVING COUNT(orders.orderid) > 2;