create database example4;
use example4;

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
    employee_name VARCHAR(50),
    company_name VARCHAR(50),
    salary INT,
    FOREIGN KEY (employee_name) REFERENCES employee(employee_name),
    FOREIGN KEY (company_name) REFERENCES company(company_name)
);
drop table works;
CREATE TABLE manages (
    employee_name VARCHAR(50),
    manager_name VARCHAR(50),
    FOREIGN KEY (employee_name) REFERENCES employee(employee_name)
);
drop table manages;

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

-- c
select e.employee_name,e.street,e.city 
from employee e
join works w 
on e.employee_name =w.employee_name 
where w.company_name = "agrani";

-- d

select e.employee_name,e.street,e.city 
from employee e
join works w 
on e.employee_name =w.employee_name 
where w.company_name = "agrani" and w.salary >=12000;

-- e
select e.employee_name 
from works w
join company c 
on w.company_name = c.company_name
join employee e 
on e.employee_name = w.employee_name
where c.city = e.city; 

-- SELECT E.employee_name, E.city, C.company_name, C.city
-- FROM Employee E
-- JOIN Works W ON E.employee_name = W.employee_name
-- JOIN Company C ON W.company_name = C.company_name
-- WHERE E.city = C.city;

-- f
show tables;
select e.employee_name,e.street,e.city,ee.city 
from manages m 
join employee e 
on e.employee_name = m.employee_name
join employee ee
on m.manager_name = ee.employee_name 
where e.city =ee.city and e.street = ee.street;

-- g
select employee_name from works
where company_name not in ("Sonali");

-- h
select employee_name from works
where salary > (
select  max(salary) from works
where company_name ="janata"
) ;

-- i
 select employee_name from works w
where salary > (
select  avg(salary) from works
where company_name = w.company_name
) ;

-- select w.employee_name from works w 
-- join works ww 
-- on w.employee_name = ww.employee_name
-- where w.salary > ww.avg(salary) and w.company_name = ww.company_name;

-- j

select company_name ,count(employee_name) from works
group by (company_name)
order by company_name desc 
limit 1 ;

-- k
select company_name ,sum(salary) from works
group by (company_name)
limit 1;

-- l
select company_name ,avg(salary)
from works
group by (company_name)
having avg(salary) > (
select avg(salary) from works w
where w.company_name="agrani"
);

-- o
update works w 
join manages m
on m.manager_name = w.employee_name
set w.salary = w.salary + .1* w.salary;

select w.*,m.* from works w
join manages m 
on w.employee_name = m.manager_name ;

-- p

update works w 
join manages m
on m.manager_name = w.employee_name
set w.salary = case
			when (w.salary > 19000) then w.salary + .1* w.salary 
			when (w.salary < 19000) then w.salary + .03* w.salary 
            else w.salary
end ;

select w.* from works w
join manages m 
on w.employee_name = m.manager_name ;




-- r
CREATE VIEW manager_avg_salary AS
SELECT m.manager_name,
       AVG(w.salary) AS avg_salary
FROM manages m
JOIN works w
ON m.employee_name = w.employee_name
GROUP BY m.manager_name;

SELECT * FROM manager_avg_salary;




