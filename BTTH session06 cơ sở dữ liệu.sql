 create database USER_VIP;
 use  USER_VIP;
 
 create table users (
 userID int primary key,
 fullname varchar(50) 

 );
 
  create table hotels(
 hotelID int primary key,
 hotelName varchar(50),
 starRating varchar (25)
 );
 
 create table booking(
 total decimal ( 16,2),
 status varchar(50),
 userID int,
 hotelID int,
 foreign key (userID) references users ( userID),
 foreign key (hotelID) references hotels ( hotelID)
 );
 
 
 insert into users(userID, fullname)
 values 
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C'),
(4, 'Pham Thi D'),
(5, 'Hoang Van E'),
(6, 'Do Thi F'),
(7, 'Bui Van G'),
(8, 'Dang Thi H'),
(9, 'Ngo Van I'),
(10, 'Phan Thi K');

insert into booking ( userID, hotelID, total, status)
values
(1, 3, 30000000, 'COMPLETED'),
(1, 3, 25000000, 'COMPLETED'),

(2, 2, 20000000, 'COMPLETED'),
(2, 2, 15000000, 'COMPLETED'),

(3, 5, 40000000, 'COMPLETED'),
(3, 5, 20000000, 'COMPLETED'),

(4, 1, 10000000, 'COMPLETED'),
(5, 4, 12000000, 'COMPLETED'),

(6, 6, 60000000, 'COMPLETED'),

(7, 7, 5000000, 'CANCELLED');
insert into hotels( hotelID, hotelName, starRating)
values
(1, 'Sunrise Hotel', '3 sao'),
(2, 'Ocean View Hotel', '4 sao'),
(3, 'Golden Palace Hotel', '5 sao'),
(4, 'Blue Sea Hotel', '3 sao'),
(5, 'Luxury Stay Hotel', '5 sao'),
(6, 'Grand Royal Hotel', '5 sao'),
(7, 'Sunshine Hotel', '4 sao'),
(8, 'Paradise Hotel', '4 sao'),
(9, 'Diamond Hotel', '5 sao'),
(10, 'Elite Hotel', '3 sao');



select u.userID, u.fullname, h.starRating , sum(total) sum_total
from users u
join booking b on b. userID = u. userID
join hotels h on h. hotelID = b.hotelID
group by h.starRating , u.userID, u.fullname;
 
 
 select u.userID, h.hotelID  from users u
join booking b on b. userID = u. userID
join hotels h on h. hotelID = b.hotelID
where b.status = 'COMPLETED'
group by u.userID, h.hotelID;

select u.userID, u.fullname,h.starRating , sum(total) sum_total
from users u
join booking b on b. userID = u. userID
join hotels h on h. hotelID = b.hotelID
group by h.starRating , u.userID
having sum_total > 50000000;

select u.userID, h.starRating , b.total
from users u
join booking b on b. userID = u. userID
join hotels h on h. hotelID = b.hotelID
group by h.starRating , u.userID, b.total
order by h.staRating DESC, b.total DESC;


 
 
 
 