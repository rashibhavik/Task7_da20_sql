------------------TASK7------------------------------
--CREATE 3 DOMAIN IN QUERY 

-- 1. create domain salary_domain (must be positive and greater than 5000)
create domain salary_domain as numeric(10,2)
check (value > 5000);

-- 2. create domain pincode_domain (must be 6 digits)
create domain pincode_domain as char(6)
check (value ~ '^[0-9]{6}$');

-- 3. create domain username_domain (must be lowercase letters and 5–15 chars)
create domain username_domain as varchar(15)
check (value ~ '^[a-z]{5,15}$');

-- create employees table using the domains
create table employees (
    emp_id serial primary key,     -- unique employee id
    username username_domain,      
    salary salary_domain,          
    pincode pincode_domain         
);

-- insert first employee with valid username, salary, and pincode
insert into employees (username, salary, pincode) values ('johnsmith', 12000.50, '560001');

insert into employees (username, salary, pincode) values ('michael', 15000.00, '400021');

insert into employees (username, salary, pincode) values ('davidk', 20000.75, '110011');

-- modify the salary constraint so now salary must be greater than 10000
alter table employees
add constraint chk_salary_not_null
check (salary > 10000);

select * from employees
--------------------------------------------------------------------------------------------

--create 2 enum 

-- create enum for gender
create type gender_enum as enum ('male', 'female', 'other');

alter table employees
add column status gender_enum

select * from employees

update employees set status = 'female'


-- create enum for account_status
create type account_status_enum as enum ('active', 'inactive', 'suspended');

alter table employees
add column acc_status1 account_status_enum 

select * from employees

update employees set acc_status1 = 'inactive'
-------------------------------------------------------------------------------------
--create a function with multi if statement check   

-- function to check employee performance based on score
create or replace function get_employees_performance(score int)
returns text as $$
begin
    if score >= 90 then
        return 'excellent';
    elsif score >= 75 then
        return 'good';
    elsif score >= 50 then
        return 'average';
    else
        return 'poor';
    end if;
end;
$$ language plpgsql;

select get_employees_performance(1)

select * from college

select name, email, prof_count, grade, get_employees_performance(prof_count), get_employees_performance(student_count)from college



