create database subqueries
use subqueries ;
create table Departments (department_id VARCHAR (5) PRIMARY KEY, DEPARTMENT_NAME VARCHAR(50),
LOCATION VARCHAR (50)); 
insert INTO departments (department_id, DEPARTMENT_NAME, LOCATION)
values ('D01', 'SALES', 'MUMBAI'),
('D02', 'MARKETING', 'DELHI'),
('DO3', 'FINANCE', 'PUNE'),
('D04', 'HR', 'BENGALURU'),
('D05', 'IT', 'HYDERABAD');

Create Table Employee ( emp_id INT PRIMARY KEY, name VARCHAR(50),
 department_id VARCHAR(5), salary INT );
 insert into employee (emp_id, name, department_id, salary)
 values (101, 'Abhishek', 'D01', 62000),
 (102, 'Shubham', 'D01', 58000),
 (103, 'Priya', 'D02', 67000),
 (104, 'Rohit', 'D02', 64000),
 (105, 'Neha', 'D03', 72000),
 (106, 'Aman', 'D03', 55000),
 (107, 'Ravi', 'D04', 60000),
 (108, 'Sneha', 'D04', 75000),
 (109, 'Kiran', 'D05', 70000),
 (110, 'Tanuja', 'D05', 65000);
 
 Create Table sales (sale_id INT PRIMARY KEY, emp_id INT, sale_amount INT, sale_date DATE);
 Insert into sales (sale_id, emp_id, sale_amount, sale_date)
 values (201, 101, 4500, '2025-01-05'),
 (202, 102, 7800, '2025-01-10'),
 (203, 103, 6700, '2025-01-14'),
 (204, 104, 12000, '2025-01-20'),
 (205, 105, 9800, '2025-02-02'),
 (206, 106, 10500, '2025-02-05'),
 (207, 107, 3200, '2025-02-09'),
 (208, 108, 5100, '2025-02-15'),
 (209, 109, 3900, '2025-02-20'),
 (210, 110, 7200, '2025-03-01');
 
 -- BASIC LEVEL ANSWERS 
 --1 Select name from employee where salary > (select avg(salary) from employee) ; 
 
 --2 select * from employee where department_id = (select department_id from employee
      group by department_id order by avg(salary) DESC limit 1) ;
      
 --3 select * from employee where emp_id IN (select distinct emp_id from sales) ;    
 
 --4 select * from employee where emp_id = (select emp_id from sales order by sale_amount
      DESC LIMIT 1);
      
 --5 select name from employee where salary > (select salary from employee where name =
      'shubham');
      
      INTERMEDIATE LEVEL
      
  --1 select * from employee
       where department_id =( Select department_id from employee where name ='Abhishek')
       AND name <> 'Abhishek';
       
   --2 select department_name from departments where department_id IN 
       (select department_id from employee where salary > 60000);
       
   --3 select department_name from departments where department_id =
        (select department_id from employee where emp_id =( select emp_id from sales 
		order by sale_amount desc limit 1));
        
   --4 select * from employee where emp_id IN (select emp_id from sales where sale_amount
      > ( select avg (sale_amount) from sales));
      
   --5 select sum(sale_amount) from sales where emp_id IN (select emp_id from employee
        where salary > (select avg (salary) from employee));
        
        ADVANCED LEVEL
        
    --1 select * from employee where emp_id not in (select emp_id from sales);    
        
    --2 SELECT department_name from departments where department_id IN ( select 
        department_id from employee group by department_id having AVG (salary) > 55000);
        
     --3 select department_name from departments where department_id IN (select department_id 
	     from employee where emp_id in( select emp_id
         from sales Group by emp_id Having sum(sale_amount) > 10000));
         
    --4 select * from employee where emp_id =( select emp_id from sales order by sale_amount
        desc limit 1 offset 1);
        
	--5 select name from employee where salary > (select max(sale_amount) from sales);
        
    