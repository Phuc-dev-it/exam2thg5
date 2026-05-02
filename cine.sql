create database cinema_db;
use cinema_db;

create table movies (
    id int primary key auto_increment,
    title varchar(255) not null,
    duration_minutes int,
    age_restriction int default 0,
    check (age_restriction in (0, 13, 16, 18))
);

create table rooms (
    id int primary key auto_increment,
    name varchar(100) not null,
    max_seats int,
    status varchar(20) default 'active',
    check (status in ('active', 'maintenance'))
);

create table showtimes (
    id int primary key auto_increment,
    movie_id int,
    room_id int,
    show_time datetime,
    ticket_price decimal(10,2),
    check (ticket_price >= 0),
    foreign key (movie_id) references movies(id),
    foreign key (room_id) references rooms(id)
);

create table bookings (
    id int primary key auto_increment,
    showtime_id int,
    customer_name varchar(255),
    phone varchar(20),
    booking_date datetime,
    foreign key (showtime_id) references showtimes(id)
);

insert into movies (title, duration_minutes, age_restriction) 
values
	('avengers', 120, 13),
	('spiderman', 110, 13),
	('fast and furious', 130, 16),
	('the nun', 100, 18);
    
insert into rooms (name, max_seats, status) 
values
	('room 1', 100, 'active'),
	('room 2', 80, 'active'),
	('room 3', 60, 'maintenance');

insert into showtimes (movie_id, room_id, show_time, ticket_price) 
values
	(1, 1, '2026-05-02 10:00:00', 50000),
	(2, 1, '2026-05-02 14:00:00', 60000),
	(3, 2, '2026-05-02 16:00:00', 70000),
	(4, 2, '2026-05-02 20:00:00', 80000),
	(1, 1, '2026-05-03 18:00:00', 55000);

insert into bookings (showtime_id, customer_name, phone, booking_date) 
values
	(1, 'nguyen van a', '0901111111', now()),
	(1, 'tran thi b', '0902222222', now()),
	(2, 'le van c', '0903333333', now()),
	(2, 'pham thi d', '0904444444', now()),
	(3, 'hoang van e', '0905555555', now()),
	(3, 'do thi f', '0906666666', now()),
	(4, 'vo van g', '0907777777', now()),
	(4, 'phan thi h', '0908888888', now()),
	(5, 'ngo van i', '0909999999', now()),
	(5, 'bui thi k', '0910000000', now());
    
update rooms
set status = 'maintenance'
where id = 1;

update showtimes
set room_id = 2
where room_id = 1;

delete from bookings
where phone = '0987654321';

delete from bookings
where showtime_id in (
    select id from showtimes where movie_id = 3
);

delete from showtimes
where movie_id = 3;

delete from movies
where id = 3;