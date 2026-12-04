create database Eventmgtm;
use Eventmgtm;

create table venues(
venue_id int primary key,
venue_name varchar(100),
location varchar(50),
capacity int
);

create table organizers(
organizer_id int primary key,
organizer_name varchar(100),
contact_email varchar(100),
phone_number varchar(15)
);

create table attendees(
attendee_id int primary key,
name varchar(50),
email varchar(100),
phone_number varchar(15)
);

create table occasions(
event_id int primary key,
event_name varchar(100),
event_date date,
venue_id int,
organizer_id int,
ticket_price decimal(10,2),
total_seats int,
available_seats int,
foreign key (venue_id) references venues(venue_id),
foreign key (organizer_id) references organizers(organizer_id)
);

create table tickets(
ticket_id int primary key,
event_id int,
attendee_id int,
booking_date date,
status enum ('confirmed','cancelled','pending') default 'pending',
foreign key (event_id) references occasions(event_id),
foreign key (attendee_id) references attendees(attendee_id)
);


create table payments(
payment_id int primary key,
ticket_id int,
amount_paid decimal(10,2),
payment_status enum ('success','failed','pending') default 'pending',
payment_date date,
foreign key (ticket_id) references tickets(ticket_id)
);


insert into venues values
(1,'Grand Arena','Ahmedabad',500),
(2,'Tech Hub Auditorium','Mumbai',1000),
(3,'Open Air Theatre','Banglore',1500);

insert into organizers values
(101,'Apex','contact@apexevent.com','9825645852'),
(102,'Starlight Productions', 'info@starlight.com', '9123456780');

insert into occasions values
(111,'Tech Summit 2026','2026-12-15',2,101,1500.00,200,120),
(112,'Winter Music Festival','2026-12-25',1,102,2500,500,0),
(113,'Startup Pitch','2027-01-10',3,101,500.00,1000,998),
(114,'AI Workshop','2026-12-20',2,101,1000.00,200,200);


insert into attendees values
(1111,'Isha Shah','isha@email.com','8965232559'),
(2222,'Vaidehi Patel','vaidu@email.com','9856412565'),
(3333,'Yash Madhu','yash@email.com','8594289356'),
(4444,'Mitansh Mehta','mitansh@email.com','9865425398');

insert into tickets values
(1011,111,1111,'2026-12-02','confirmed'),
(1012, 111, 2222, '2026-11-29', 'pending'),
(1013, 112, 1111, '2026-11-24', 'confirmed'),
(1014, 113, 3333, '2026-11-15', 'confirmed');


insert into payments values
(1101,1011,1500.00,'success','2026-12-02'),
(1102,1012,1500.00,'pending','2026-11-29'),
(1103,1013,2500.00,'success','2026-11-14'),
(1104,1014,500.00,'failed','2026-11-15');


-- CRUD Operations
-- Add
insert into occasions values
(115,'Comedy Night','2026-12-30',1,102,800.00,500,500);

-- Read and search
select * from occasions where event_name like '%Tech%';

-- Update
update occasions set available_seats =available_seats - 1 
where event_id = 111;

select * from occasions;

-- Delete
delete from tickets where status = 'cancelled';

-- SQL Clause
-- Upcoming Events
select occasions.event_id, occasions.event_name, occasions.event_date, venues.venue_name, venues.location
from occasions, venues
where occasions.venue_id = venues.venue_id
and venues.location = 'Mumbai'
and occasions.event_date >= '2026-12-04';

-- Top 5 highest revenue generating events
select o.event_name, SUM(p.amount_paid) AS total_revenue
from occasions o, tickets t, payments p
where o.event_id = t.event_id
and t.ticket_id = p.ticket_id
and p.payment_status = 'success'
group by o.event_name
having SUM(p.amount_paid) > 0
order by total_revenue desc
limit 5;


-- tickets booked in last 7 days
select a.attendee_id,a.name,a.email,t.booking_date
from attendees a, tickets t
where a.attendee_id = t.attendee_id
and t.booking_date >= '2026-11-27';

-- And,or,not
-- AND
select event_id,event_name,event_date,total_seats,available_seats
from occasions
where month(event_date) =12
and available_seats > (total_seats * 0.50);

-- Not
select event_id,event_name,available_seats
from occasions
where not available_seats = 0;

-- Sorting and grouping
-- events by ascending order
 select * from occasions order by event_date asc;
 
 -- count number of attendees er event
select o.event_name, count(t.attendee_id) as total_attendees
from occasions o
left join tickets t on o.event_id = t.event_id and t.status = 'confirmed'
group by o.event_id, o.event_name;

-- Aggregate function
-- total revenue generated from all events
select sum(amount_paid) as total_revenue
from payments
where payment_status = 'success';

-- avg ticket price across all events
select AVG(ticket_price) AS average_ticket_price,
min(ticket_price) AS lowest_ticket_price,
max(ticket_price) AS highest_ticket_price
from occasions;

-- string Manipulation
select organizer_id, upper(organizer_name) as uppercase_name
from organizers;

select attendee_id, trim(name) as clean_name from attendees;

select attendee_id, name, ifnull(email, 'Not Provided') as email_status
from attendees;

-- cumulative sum
select payment_id,payment_date,amount_paid,
sum(amount_paid) over (order by payment_date,payment_id) as cumulative_sales
from payments
where payment_status = 'success';



select o.event_name, t.booking_date,
count(t.attendee_id) over (partition by o.event_id order by t.booking_date) as running_total_attendees
From occasions o, tickets t
where  o.event_id = t.event_id;
 