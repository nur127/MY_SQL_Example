create database ex4;
use ex4;
CREATE TABLE employee (
    employee_name VARCHAR(50) PRIMARY KEY,
    street VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE company (
    company_name VARCHAR(50) PRIMARY KEY,
    city VARCHAR(50)
);

CREATE TABLE works (
    employee_name VARCHAR(50) primary key,
    company_name VARCHAR(50),
    salary INT,
    FOREIGN KEY (employee_name) REFERENCES employee(employee_name),
    FOREIGN KEY (company_name) REFERENCES company(company_name)
);
-- drop table works;
CREATE TABLE manages (
    employee_name VARCHAR(50) primary key,
    manager_name VARCHAR(50),
    FOREIGN KEY (employee_name) REFERENCES employee(employee_name)
);
-- drop table manages;

INSERT INTO employee VALUES ('Arif', '51 upashahar', 'Rajshahi');
INSERT INTO employee VALUES ('Sumon', '52 east', 'Moynamati');
INSERT INTO employee VALUES ('Sagor', 'Neemgachhi', 'Sirajgong');
INSERT INTO employee VALUES ('Abdul', 'Binodpur', 'Rajshahi');
INSERT INTO employee VALUES ('Himesh', 'Nazrul avenue', 'Dhaka');
INSERT INTO employee VALUES ('Amirul', 'Chawk bazar', 'Sylhet');
INSERT INTO employee VALUES ('Sajib', '99 north', 'Chittagong');

INSERT INTO company VALUES ('Agrani', 'Rajshahi');
INSERT INTO company VALUES ('Sonali', 'Sylhet');
INSERT INTO company VALUES ('Janata', 'Dhaka');

INSERT INTO works VALUES ('Sumon', 'Agrani', 12000);
INSERT INTO works VALUES ('Abdul', 'Sonali', 13000);
INSERT INTO works VALUES ('Himesh', 'Agrani', 6000);
INSERT INTO works VALUES ('Amirul', 'Sonali', 20000);
INSERT INTO works VALUES ('Sagor', 'Sonali', 8000);
INSERT INTO works VALUES ('Arif', 'Janata', 13000);
INSERT INTO works VALUES ('Sajib', 'Janata', 9000);

INSERT INTO manages VALUES ('Amirul', 'Amirul');
INSERT INTO manages VALUES ('Abdul', 'Amirul');
INSERT INTO manages VALUES ('Sagor', 'Amirul');
INSERT INTO manages VALUES ('Sumon', 'Sumon');
INSERT INTO manages VALUES ('Himesh', 'Sumon');
INSERT INTO manages VALUES ('Arif', 'Arif');
INSERT INTO manages VALUES ('Sajib', 'Arif');


-- query-c
select e.employee_name ,e.city, e.street from employee e
join works w 
on e.employee_name = w.employee_name
where w.company_name="Agrani";

-- query e
select e.employee_name from works w
join company c
on w.company_name = c.company_name
join employee e 
on e.employee_name = w.employee_name
where e.city = c.city;

-- query-f 
select e.* , m.*,ee.*from employee e
join manages m
on e.employee_name = m.employee_name
join employee ee 
on m.manager_name = ee.employee_name
where e.city = ee.city and e.street = ee.street;

-- query-h
select * from works 
where salary > (
select max(salary) from works where company_name ="Janata"
);

-- query-l

select company_name, avg(salary) from works
group by(company_name) 
having avg(salary) > (
select avg(salary) from works 
where company_name="agrani"
);

-- query-p

update works w 
join manages m
on m.manager_name = w.employee_name
set w.salary = case
				when w.salary >19000 then w.salary+w.salary*.1
				when w.salary < 19000 then w.salary+w.salary*.03
                else w.salary
end;


create view manager_avg_salary as
select m.manager_name ,avg(w.salary)
from works w
join manages m
on m.employee_name = w.employee_name
group by m.manager_name;

select * from manager_avg_salary;
















create database trigger1;
use trigger1;


create table custromers(
stu_id int primary key,
name varchar(50),
age int
);

delimiter //
create trigger age_cheker
before insert on custromers
for each row
begin
if 
new.age < 0 then set new.age=0;
end if;
end; //
delimiter 

USE trigger1;

-- Insert a normal age
INSERT INTO custromers (stu_id, name, age) VALUES (1, 'Nur Alam', 25);

-- Insert a negative age (trigger will set it to 0)
INSERT INTO custromers (stu_id, name, age) VALUES (2, 'Saidur', -5);

-- Insert age = 0
INSERT INTO custromers (stu_id, name, age) VALUES (3, 'Rafid', 0);

select * from custromers;

create table c2(
cus_id int primary key,
name varchar(50),
age int
);

create table meassage(
id int primary key,
message varchar(50)
);

delimiter //
create trigger msg_check
after insert on c2 
for each row
begin 
if 
new.age<0 then
insert into meassage (id,message) values(new.cus_id,concat("Hi ",new.name,"Please provide Currect Age"));
end if;
end;
//
delimiter ;
INSERT INTO c2 (cus_id, name, age) VALUES (5, 'Nur Alam', -5);

SELECT * FROM meassage;


create table student (
id int primary key,
name varchar(50),
cgpa decimal
);

CREATE TABLE student (
    stu_id INT PRIMARY KEY,
    name VARCHAR(50),
    gpa DECIMAL(3,2)
);
DROP TABLE STUDENT;

CREATE TABLE Apply (
    apply_id INT AUTO_INCREMENT PRIMARY KEY,
    stu_id INT,
    hallId VARCHAR(2),
    hallName VARCHAR(50),
    applyDate DATE,
    FOREIGN KEY (stu_id) REFERENCES student(stu_id)
);


delimiter //
create trigger hallupdate
after insert on student
for each row 
begin
if new.gpa>3.9 then insert into Apply (stu_id,hallid,hallname,applydate) values(new.stu_id,"01","BB",curdate() );
elseif new.gpa>3.7 then insert into Apply (stu_id,hallid,hallname,applydate) values(new.stu_id,"02","ZR",curdate());
elseif new.gpa>3.5 then insert into Apply (stu_id,hallid,hallname,applydate) values(new.stu_id,"03","MB",curdate());
elseif new.gpa>3.3 then insert into Apply (stu_id,hallid,hallname,applydate) values(new.stu_id,"04","SJ",curdate());
elseif new.gpa>3.1 then insert into Apply (stu_id,hallid,hallname,applydate) values(new.stu_id,"05","FH",curdate());

end if;
end;
 //
 DELIMITER ;

-- GPA > 3.9 → Hall BB
INSERT INTO student (stu_id, name, gpa) VALUES (1, 'Nur Alam', 3.95);

-- GPA > 3.7 → Hall ZR
INSERT INTO student (stu_id, name, gpa) VALUES (2, 'Saidur', 3.85);

-- GPA > 3.5 → Hall MB
INSERT INTO student (stu_id, name, gpa) VALUES (3, 'Rafid', 3.6);

-- GPA > 3.3 → Hall SJ
INSERT INTO student (stu_id, name, gpa) VALUES (4, 'Masud', 3.4);

-- GPA > 3.1 → Hall FH
INSERT INTO student (stu_id, name, gpa) VALUES (5, 'Nobir', 3.2);

-- GPA ≤ 3.1 → No hall assigned
INSERT INTO student (stu_id, name, gpa) VALUES (6, 'Alam', 3.0);

SELECT * FROM APPLY;

