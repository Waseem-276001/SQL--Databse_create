--creating_database
CREATE DATABASE Test_db;
USE Test_db;
create table Employees(
 employee_id int primary key auto_increment,
 first_name varchar(50) not null,
 last_name varchar(50) not null,
 hire_date date default (CURRENT_DATE ()) ,
 email varchar(100) unique,
 phone_number varchar(100) unique,
 salary decimal(10,2) check (salary>0.0),
 employment_status enum( 'active', 'on leave', 'terminated') default 'active',
 created_at TIMESTAMP default CURRENT_TIMESTAMP,
 updated_at TIMESTAMP default CURRENT_TIMESTAMP on update  CURRENT_TIMESTAMP
 );
 

_inseting_values
 select * from Employees
 INSERT INTO Employees 
(first_name, last_name, hire_date, email, phone_number, salary, employment_status)
VALUES
('John', 'Doe', '2023-01-15', 'john.doe@example.com', '9000000001', 55000.00, 'active'),
('Jane', 'Smith', '2022-11-10', 'jane.smith@example.com', '9000000002', 60000.00, 'on leave'),
('Michael', 'Johnson', '2021-07-25', 'michael.j@example.com', '9000000003', 45000.00, 'terminated'),
('Emily', 'Davis', '2023-05-01', 'emily.davis@example.com', '9000000004', 70000.00, 'active'),
('David', 'Wilson', '2022-02-20', 'david.wilson@example.com', '9000000005', 52000.00, 'active'),
('Sophia', 'Brown', '2023-08-14', 'sophia.brown@example.com', '9000000006', 48000.00, 'active'),
('Liam', 'Taylor', '2021-03-18', 'liam.taylor@example.com', '9000000007', 75000.00, 'on leave'),
('Olivia', 'Anderson', '2023-06-30', 'olivia.anderson@example.com', '9000000008', 64000.00, 'active'),
('Ethan', 'Thomas', '2022-09-05', 'ethan.thomas@example.com', '9000000009', 58000.00, 'active'),
('Ava', 'Martinez', '2023-12-12', 'ava.martinez@example.com', '9000000010', 50000.00, 'active'),
('Noah', 'White', '2021-04-11', 'noah.white@example.com', '9000000011', 72000.00, 'terminated'),
('Isabella', 'Harris', '2022-01-20', 'isabella.harris@example.com', '9000000012', 53000.00, 'active'),
('Mason', 'Clark', '2023-03-15', 'mason.clark@example.com', '9000000013', 61000.00, 'active'),
('Mia', 'Lewis', '2022-07-29', 'mia.lewis@example.com', '9000000014', 47000.00, 'active'),
('Lucas', 'Walker', '2021-09-10', 'lucas.walker@example.com', '9000000015', 80000.00, 'on leave'),
('Amelia', 'Hall', '2023-11-05', 'amelia.hall@example.com', '9000000016', 56000.00, 'active'),
('James', 'Allen', '2022-05-22', 'james.allen@example.com', '9000000017', 67000.00, 'active'),
('Charlotte', 'Young', '2021-08-14', 'charlotte.young@example.com', '9000000018', 75000.00, 'active'),
('Benjamin', 'King', '2023-09-19', 'benjamin.king@example.com', '9000000019', 58000.00, 'terminated'),
('Harper', 'Wright', '2022-03-11', 'harper.wright@example.com', '9000000020', 62000.00, 'active'),
('Elijah', 'Lopez', '2023-04-25', 'elijah.lopez@example.com', '9000000021', 69000.00, 'active'),
('Evelyn', 'Hill', '2022-10-08', 'evelyn.hill@example.com', '9000000022', 54000.00, 'on leave'),
('Alexander', 'Scott', '2021-06-17', 'alexander.scott@example.com', '9000000023', 80000.00, 'active'),
('Abigail', 'Green', '2023-07-21', 'abigail.green@example.com', '9000000024', 47000.00, 'active'),
('Daniel', 'Adams', '2022-12-30', 'daniel.adams@example.com', '9000000025', 66000.00, 'active'),
('Ella', 'Baker', '2023-02-14', 'ella.baker@example.com', '9000000026', 52000.00, 'active'),
('Matthew', 'Nelson', '2021-11-03', 'matthew.nelson@example.com', '9000000027', 73000.00, 'terminated'),
('Scarlett', 'Carter', '2022-08-18', 'scarlett.carter@example.com', '9000000028', 49000.00, 'active'),
('Henry', 'Mitchell', '2023-10-02', 'henry.mitchell@example.com', '9000000029', 70000.00, 'active'),
('Aria', 'Perez', '2022-06-06', 'aria.perez@example.com', '9000000030', 56000.00, 'on leave');

_altering _database

ALTER TABLE employees 
ADD COLUMN emergency_contact VARCHAR(100) NOT NULL DEFAULT 'Unknown: 0000000000',
ADD CONSTRAINT chk_emergency_contact CHECK (CHAR_LENGTH(emergency_contact) >= 5);

_adding_column _in _database

ALTER TABLE employees 
ADD COLUMN deparment_id INT;

CREATE TABLE departments (

department_id INT PRIMARY KEY AUTO_INCREMENT,

department_name VARCHAR(100) NOT NULL,

location VARCHAR(100),

created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP

);


_adding_column _in _database
select * from departments;
 select * from Employees;
ALTER TABLE employees
ADD COLUMN department_id INT,
ADD CONSTRAINT fk_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id);
    
    
    INSERT INTO departments (department_name, location)
VALUES
('Human Resources', 'New Delhi'),
('Finance', 'Mumbai'),
('IT', 'Bangalore'),
('Marketing', 'Hyderabad'),
('Operations', 'Chennai'),
('Human Resources', 'New Delhi'),
('Finance', 'Mumbai'),
('IT', 'Bangalore'),
('Marketing', 'Hyderabad'),
('Operations', 'Chennai'),
('Human Resources', 'New Delhi'),
('Finance', 'Mumbai'),
('IT', 'Bangalore'),
('Marketing', 'Hyderabad'),
('Operations', 'Chennai'),
('Human Resources', 'New Delhi'),
('Finance', 'Mumbai'),
('IT', 'Bangalore'),
('Marketing', 'Hyderabad'),
('Operations', 'Chennai'),
('Human Resources', 'New Delhi'),
('Finance', 'Mumbai'),
('IT', 'Bangalore'),
('Marketing', 'Hyderabad'),
('Operations', 'Chennai');

select * from departments;

 select * from Employees;

