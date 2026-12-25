create database hospital;
use hospital;
create table docters
(docter_id int primary key,
docter_name varchar(30) not null unique,
speciality varchar(20) not null);
describe docters;
insert into  docters(docter_id,docter_name,speciality)
values (1,'dr.rahu','genaral'),
(2,'dr.reema','cardiology'),
(3,'dr.anu','radiology');
select * from docters;
create table patiants
(patiant_id int primary key,
patiant_name varchar(30) not null unique,
age int );
describe patiants;
insert into patiants (patiant_id,patiant_name,age)
values (1,'anu',20),
(2,'vishnu',25),
(3,'anupama',25);
select * from patiants;
create table apointments
(appt_id int primary key,
docter_id int not null,
patiant_id int not null,
appoint_date date ,
fee decimal(5,2) default 200);
describe apointments ;
insert into apointments (appt_id,docter_id,patiant_id,appoint_date,fee)
values (1,1,1,'2021-01-02',200),
(2,2,2,'2021-03-04',250),
(3,2,2,'2021-03-21',300);
select * from apointments;
insert into  docters(docter_id,docter_name,speciality)
values (4,'dr.anandhu','pediatrics'),
(5,'dr.reenu','ent'),
(6,'dr.vishnu','ortho'),
(7,'dr.sithara','gynacology');
select * from docters;
insert into patiants (patiant_id,patiant_name,age)
values (4,'keerthan',30),
(5,'arun',27),
(6,'anajana',35),
(7,'anaga',30);
select * from patiants;
insert into apointments (appt_id,docter_id,patiant_id,appoint_date,fee)
values (4,4,4,'2021-01-02',200),
(5,25,5,'2021-03-04',250),
(6,6,6,'2021-03-21',300),
(7,7,7,'2021-03-05',400);
select * from apointments;
-- ====================================================================
-- 1. Add a column to the doctors table to store each doctor's phone number.
ALTER TABLE docters ADD COLUMN phone VARCHAR(10);
-- 2. Add a column to the patients table to store each patient's city;
ALTER TABLE patiants ADD COLUMN city VARCHAR(30);
-- 3. Add a column to the appointments table to store the reason for the visit.
ALTER TABLE apointments ADD COLUMN reason VARCHAR(100);
-- 4. Change the phone number column in the doctors table so that it can store up to 15 characters.
ALTER TABLE docters MODIFY COLUMN phone VARCHAR(15);
-- 5. Change the fee column in the appointments table so that it can store amounts with two digits after the decimal point.
ALTER TABLE apointments MODIFY COLUMN fee DECIMAL(10,2);
-- 6. Change the city column in the patients table so that it can store up to 50 characters.
ALTER TABLE patiants MODIFY COLUMN city VARCHAR(50);
-- 7. Rename the specialty column in the doctors table to department.
ALTER TABLE docters RENAME COLUMN speciality TO department;
-- 8. Rename the city column in the patients table to hometown.
ALTER TABLE patiants RENAME COLUMN city TO hometown;
-- 9. Remove the reason column from the appointments table.
ALTER TABLE apointments DROP COLUMN reason;
-- 10. Rename the appointments table to visits.
RENAME TABLE apointments TO visits;
-- 11. Rename the visits table back to appointments.
RENAME TABLE visits TO apointments;





