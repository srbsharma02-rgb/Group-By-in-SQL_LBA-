-- Create Database
CREATE DATABASE EmployeePractice;
GO

USE EmployeePractice;
GO

-- Create Employee Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Department VARCHAR(50),
    City VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- Insert 10 Records
INSERT INTO Employees VALUES
(1, 'Amit', 'IT', 'Delhi', 50000),
(2, 'Rahul', 'IT', 'Mumbai', 60000),
(3, 'Priya', 'HR', 'Delhi', 45000),
(4, 'Neha', 'Finance', 'Pune', 70000),
(5, 'Vikas', 'HR', 'Mumbai', 55000),
(6, 'Rohit', 'IT', 'Delhi', 65000),
(7, 'Anjali', 'Finance', 'Pune', 75000),
(8, 'Karan', 'HR', 'Delhi', 48000),
(9, 'Sneha', 'IT', 'Mumbai', 58000),
(10, 'Manish', 'Finance', 'Pune', 80000);

-- View Data
SELECT * FROM Employees;
/* Total salary by department*/
select department, sum(salary) as salary
from employees
group by department

/* Find the average salary by department*/
select department, avg(salary) as salary
from employees
group by department
 
 /* Highest salary paid in each department */
 select department, Max(salary) as Highest_salary
 from employees
 group by department

 /*Find total employees in each department*/
 select department,count(EmployeeId)
 from employees
 group by department

 /* */
 select department,count(employeeid)
 from employees
 group by department
 
/* Find the min salary in each department*/
select department, min(salary) as salary
from  Employees  
group by Department