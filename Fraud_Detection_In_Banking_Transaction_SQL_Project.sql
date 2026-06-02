create database banking_fraud_detection;
use banking_fraud_detection;

CREATE TABLE customers(
    customer_id INT primary key auto_increment,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    dob DATE,
    phone VARCHAR(15),
    email VARCHAR(50),
    city VARCHAR(50)
);

drop database banking_fraud_detection


CREATE TABLE branches(
    branch_id int primary key auto_increment,
    branch_name VARCHAR(100),
    city VARCHAR(50),
    state_name VARCHAR(50)
);


CREATE TABLE accounts(
    customer_id INT,
    branch_id INT,
    account_id INT primary key auto_increment ,
    account_number VARCHAR(20) UNIQUE,
    account_type VARCHAR(20),
    balance DECIMAL(12,2),
    opening_date DATE,

    FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY(branch_id) REFERENCES branches(branch_id)
);

drop table accounts;

CREATE TABLE employees(
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_id INT,
    employee_name VARCHAR(100),
    designation VARCHAR(50),
    salary DECIMAL(10,2),

    FOREIGN KEY(branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE transactions(
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT not null,
    transaction_type VARCHAR(30),
    amount DECIMAL(12,2),
    transaction_date DATETIME,
    transaction_status VARCHAR(20),
    location VARCHAR(50),

    FOREIGN KEY(account_id) REFERENCES accounts(account_id)
);

drop table transactions

CREATE TABLE fraud_alerts(
    alert_id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_id INT,
    fraud_reason VARCHAR(255),
    severity VARCHAR(20),
    alert_date DATETIME,

    FOREIGN KEY(transaction_id) REFERENCES transactions(transaction_id)
);

CREATE TABLE login_activity(
    login_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    login_time DATETIME,
    ip_address VARCHAR(50),
    login_status VARCHAR(20),

    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE atm_transactions(
    atm_transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    atm_location VARCHAR(100),
    withdrawal_amount DECIMAL(10,2),
    transaction_time DATETIME,

    FOREIGN KEY(account_id) REFERENCES accounts(account_id)
);

CREATE TABLE credit_cards(
    card_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    card_number VARCHAR(20),
    card_type VARCHAR(30),
    expiry_date DATE,

    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE card_transactions(
    card_transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    card_id INT,
    merchant_name VARCHAR(100),
    amount DECIMAL(10,2),
    transaction_date DATETIME,

    FOREIGN KEY(card_id) REFERENCES credit_cards(card_id)
);

CREATE TABLE loans(
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    loan_type VARCHAR(50),
    loan_amount DECIMAL(12,2),
    loan_status VARCHAR(30),

    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);
drop table loans
drop  table loan_payments;

CREATE TABLE beneficiaries(
    beneficiary_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    beneficiary_name VARCHAR(100),
    bank_name VARCHAR(100),

    FOREIGN KEY(account_id) REFERENCES accounts(account_id)
);


CREATE TABLE otp_verification(
    otp_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    otp_code VARCHAR(10),
    verification_status VARCHAR(20),
    sent_time DATETIME,

    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE audit_logs(
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    activity VARCHAR(255),
    activity_time DATETIME,

    FOREIGN KEY(account_id) REFERENCES accounts(account_id)
);


INSERT INTO customers(first_name,last_name,gender,dob,phone,email,city)
VALUES
('Jayasree','Kumar','Female','2001-05-10','9876543201','jaya1@gmail.com','Chennai'),
('Varshini','Raj','Female','2000-08-15','9876543202','varshini2@gmail.com','Bangalore'),
('Arun','Prakash','Male','1999-04-12','9876543203','arun3@gmail.com','Hyderabad'),
('Divya','R','Female','2002-03-11','9876543204','divya4@gmail.com','Mumbai'),
('Karthik','S','Male','1998-01-19','9876543205','karthik5@gmail.com','Delhi'),
('Priya','Mohan','Female','1997-06-21','9876543206','priya6@gmail.com','Pune'),
('Suresh','Babu','Male','1995-08-08','9876543207','suresh7@gmail.com','Kolkata'),
('Anitha','Devi','Female','1996-11-17','9876543208','anitha8@gmail.com','Chennai'),
('Ravi','Kiran','Male','2001-12-25','9876543209','ravi9@gmail.com','Bangalore'),
('Meena','Lakshmi','Female','1999-09-14','9876543210','meena10@gmail.com','Hyderabad'),
('Ajay','Kumar','Male','1997-04-20','9876543211','ajay11@gmail.com','Mumbai'),
('Sneha','Reddy','Female','2000-02-12','9876543212','sneha12@gmail.com','Delhi'),
('Vijay','Sharma','Male','1998-05-09','9876543213','vijay13@gmail.com','Chennai'),
('Keerthi','Nair','Female','1996-07-18','9876543214','keerthi14@gmail.com','Pune'),
('Rahul','Singh','Male','1995-10-11','9876543215','rahul15@gmail.com','Kolkata'),
('Deepa','Joseph','Female','1999-01-15','9876543216','deepa16@gmail.com','Bangalore'),
('Manoj','Das','Male','1997-03-25','9876543217','manoj17@gmail.com','Hyderabad'),
('Pooja','Kapoor','Female','2001-06-30','9876543218','pooja18@gmail.com','Delhi'),
('Ashok','M','Male','1998-09-22','9876543219','ashok19@gmail.com','Mumbai'),
('Nisha','Roy','Female','1996-11-28','9876543220','nisha20@gmail.com','Chennai'),
('Hari','Krishna','Male','1997-12-18','9876543221','hari21@gmail.com','Pune'),
('Lavanya','Iyer','Female','1999-05-19','9876543222','lavanya22@gmail.com','Bangalore'),
('Gokul','Raj','Male','1995-08-23','9876543223','gokul23@gmail.com','Hyderabad'),
('Shalini','K','Female','2000-10-01','9876543224','shalini24@gmail.com','Mumbai'),
('Vinod','Patel','Male','1998-01-17','9876543225','vinod25@gmail.com','Delhi'),
('Rekha','Shah','Female','1997-03-13','9876543226','rekha26@gmail.com','Kolkata'),
('Surya','Narayan','Male','1996-04-09','9876543227','surya27@gmail.com','Chennai'),
('Bhavya','Rao','Female','1999-07-07','9876543228','bhavya28@gmail.com','Pune'),
('Kiran','Yadav','Male','1998-09-03','9876543229','kiran29@gmail.com','Mumbai'),
('Asha','Mishra','Female','2000-12-14','9876543230','asha30@gmail.com','Hyderabad'),
('Ramesh','Naidu','Male','1995-02-27','9876543231','ramesh31@gmail.com','Delhi'),
('Swathi','Menon','Female','1996-06-06','9876543232','swathi32@gmail.com','Bangalore'),
('Naveen','K','Male','1997-08-18','9876543233','naveen33@gmail.com','Pune'),
('Harini','S','Female','1999-11-11','9876543234','harini34@gmail.com','Chennai'),
('Arvind','Pillai','Male','1998-01-08','9876543235','arvind35@gmail.com','Mumbai'),
('Madhavi','R','Female','1997-03-21','9876543236','madhavi36@gmail.com','Delhi'),
('Lokesh','B','Male','1995-05-30','9876543237','lokesh37@gmail.com','Kolkata'),
('Preethi','Jain','Female','1998-07-14','9876543238','preethi38@gmail.com','Hyderabad'),
('Sanjay','Verma','Male','1996-09-29','9876543239','sanjay39@gmail.com','Bangalore'),
('Neha','Arora','Female','2001-01-10','9876543240','neha40@gmail.com','Pune'),
('Tarun','Joshi','Male','1999-02-16','9876543241','tarun41@gmail.com','Mumbai'),
('Kavya','Reddy','Female','1998-04-24','9876543242','kavya42@gmail.com','Chennai'),
('Prakash','R','Male','1995-06-15','9876543243','prakash43@gmail.com','Delhi'),
('Monica','Das','Female','1997-08-19','9876543244','monica44@gmail.com','Hyderabad'),
('Senthil','Kumar','Male','1996-10-27','9876543245','senthil45@gmail.com','Kolkata'),
('Anu','Thomas','Female','2000-12-09','9876543246','anu46@gmail.com','Bangalore'),
('Dinesh','N','Male','1998-03-31','9876543247','dinesh47@gmail.com','Pune'),
('Reshma','Ali','Female','1997-05-12','9876543248','reshma48@gmail.com','Mumbai'),
('Murali','S','Male','1995-07-07','9876543249','murali49@gmail.com','Chennai'),
('Janani','P','Female','1999-09-20','9876543250','janani50@gmail.com','Delhi');


INSERT INTO branches(branch_name,city,state_name)
VALUES
('T Nagar Branch','Chennai','Tamil Nadu'),
('Velachery Branch','Chennai','Tamil Nadu'),
('Anna Nagar Branch','Chennai','Tamil Nadu'),
('Tambaram Branch','Chennai','Tamil Nadu'),
('Adyar Branch','Chennai','Tamil Nadu'),
('MG Road Branch','Bangalore','Karnataka'),
('Whitefield Branch','Bangalore','Karnataka'),
('Electronic City Branch','Bangalore','Karnataka'),
('BTM Branch','Bangalore','Karnataka'),
('Rajajinagar Branch','Bangalore','Karnataka'),
('Banjara Hills Branch','Hyderabad','Telangana'),
('Madhapur Branch','Hyderabad','Telangana'),
('Secunderabad Branch','Hyderabad','Telangana'),
('Kukatpally Branch','Hyderabad','Telangana'),
('Begumpet Branch','Hyderabad','Telangana'),
('Andheri Branch','Mumbai','Maharashtra'),
('Bandra Branch','Mumbai','Maharashtra'),
('Dadar Branch','Mumbai','Maharashtra'),
('Navi Mumbai Branch','Mumbai','Maharashtra'),
('Thane Branch','Mumbai','Maharashtra'),
('Connaught Branch','Delhi','Delhi'),
('Rohini Branch','Delhi','Delhi'),
('Dwarka Branch','Delhi','Delhi'),
('Saket Branch','Delhi','Delhi'),
('Karol Bagh Branch','Delhi','Delhi'),
('Pune Central Branch','Pune','Maharashtra'),
('Hadapsar Branch','Pune','Maharashtra'),
('Shivaji Nagar Branch','Pune','Maharashtra'),
('Wakad Branch','Pune','Maharashtra'),
('Kothrud Branch','Pune','Maharashtra'),
('Salt Lake Branch','Kolkata','West Bengal'),
('Howrah Branch','Kolkata','West Bengal'),
('Park Street Branch','Kolkata','West Bengal'),
('New Town Branch','Kolkata','West Bengal'),
('Dum Dum Branch','Kolkata','West Bengal'),
('Trichy Branch','Trichy','Tamil Nadu'),
('Madurai Branch','Madurai','Tamil Nadu'),
('Coimbatore Branch','Coimbatore','Tamil Nadu'),
('Salem Branch','Salem','Tamil Nadu'),
('Erode Branch','Erode','Tamil Nadu'),
('Vizag Branch','Visakhapatnam','Andhra Pradesh'),
('Vijayawada Branch','Vijayawada','Andhra Pradesh'),
('Guntur Branch','Guntur','Andhra Pradesh'),
('Nellore Branch','Nellore','Andhra Pradesh'),
('Tirupati Branch','Tirupati','Andhra Pradesh'),
('Jaipur Branch','Jaipur','Rajasthan'),
('Lucknow Branch','Lucknow','Uttar Pradesh'),
('Bhopal Branch','Bhopal','Madhya Pradesh'),
('Patna Branch','Patna','Bihar'),
('Chandigarh Branch','Chandigarh','Punjab');



INSERT INTO accounts(customer_id,branch_id,account_number,account_type,balance,opening_date)
VALUES
(1,1,'ACC1001','Savings',50000,'2023-01-10'),
(2,2,'ACC1002','Current',90000,'2022-11-15'),
(3,3,'ACC1003','Savings',75000,'2024-02-20'),
(4,4,'ACC1004','Savings',65000,'2023-06-18'),
(5,5,'ACC1005','Current',120000,'2021-09-09'),
(6,6,'ACC1006','Savings',45000,'2022-05-10'),
(7,7,'ACC1007','Current',98000,'2020-03-12'),
(8,8,'ACC1008','Savings',72000,'2021-08-14'),
(9,9,'ACC1009','Savings',61000,'2023-04-25'),
(10,10,'ACC1010','Current',150000,'2019-12-30'),
(11,11,'ACC1011','Savings',35000,'2022-01-15'),
(12,12,'ACC1012','Current',88000,'2021-02-18'),
(13,13,'ACC1013','Savings',47000,'2020-07-21'),
(14,14,'ACC1014','Savings',99000,'2023-08-11'),
(15,15,'ACC1015','Current',132000,'2021-11-10'),
(16,16,'ACC1016','Savings',52000,'2022-10-05'),
(17,17,'ACC1017','Current',101000,'2020-06-19'),
(18,18,'ACC1018','Savings',78000,'2024-01-08'),
(19,19,'ACC1019','Savings',64000,'2022-09-13'),
(20,20,'ACC1020','Current',143000,'2021-05-16'),
(21,21,'ACC1021','Savings',41000,'2020-02-20'),
(22,22,'ACC1022','Current',92000,'2023-03-17'),
(23,23,'ACC1023','Savings',85000,'2022-07-12'),
(24,24,'ACC1024','Savings',69000,'2021-09-14'),
(25,25,'ACC1025','Current',125000,'2020-12-01'),
(26,26,'ACC1026','Savings',49000,'2023-01-01'),
(27,27,'ACC1027','Current',110000,'2022-04-04'),
(28,28,'ACC1028','Savings',76000,'2021-07-07'),
(29,29,'ACC1029','Savings',58000,'2020-10-10'),
(30,30,'ACC1030','Current',135000,'2024-02-02'),
(31,31,'ACC1031','Savings',53000,'2023-05-05'),
(32,32,'ACC1032','Current',97000,'2021-08-08'),
(33,33,'ACC1033','Savings',74000,'2020-11-11'),
(34,34,'ACC1034','Savings',62000,'2022-12-12'),
(35,35,'ACC1035','Current',140000,'2021-03-03'),
(36,36,'ACC1036','Savings',46000,'2020-06-06'),
(37,37,'ACC1037','Current',99000,'2023-09-09'),
(38,38,'ACC1038','Savings',81000,'2022-02-22'),
(39,39,'ACC1039','Savings',67000,'2021-04-14'),
(40,40,'ACC1040','Current',148000,'2020-08-18'),
(41,41,'ACC1041','Savings',55000,'2023-10-10'),
(42,42,'ACC1042','Current',108000,'2022-01-20'),
(43,43,'ACC1043','Savings',79000,'2021-03-30'),
(44,44,'ACC1044','Savings',63000,'2020-05-25'),
(45,45,'ACC1045','Current',138000,'2024-04-04'),
(46,46,'ACC1046','Savings',44000,'2023-07-07'),
(47,47,'ACC1047','Current',95000,'2022-08-08'),
(48,48,'ACC1048','Savings',73000,'2021-09-09'),
(49,49,'ACC1049','Savings',60000,'2020-10-20'),
(50,50,'ACC1050','Current',145000,'2019-11-11');




INSERT INTO employees(branch_id,employee_name,designation,salary)
VALUES
(1,'Ramesh','Manager',80000),
(2,'Suresh','Cashier',40000),
(3,'Anitha','Analyst',55000),
(4,'Kumar','Officer',45000),
(5,'Priya','Manager',85000),
(6,'Ajay','Cashier',42000),
(7,'Deepa','Analyst',57000),
(8,'Lokesh','Officer',46000),
(9,'Sneha','Manager',82000),
(10,'Arun','Cashier',41000),
(11,'Harini','Analyst',59000),
(12,'Vijay','Officer',47000),
(13,'Meena','Manager',86000),
(14,'Rahul','Cashier',43000),
(15,'Pooja','Analyst',60000),
(16,'Vinod','Officer',49000),
(17,'Kiran','Manager',81000),
(18,'Lavanya','Cashier',44000),
(19,'Sanjay','Analyst',61000),
(20,'Bhavya','Officer',50000),
(21,'Gokul','Manager',83000),
(22,'Neha','Cashier',45000),
(23,'Surya','Analyst',62000),
(24,'Rekha','Officer',51000),
(25,'Tarun','Manager',87000),
(26,'Swathi','Cashier',46000),
(27,'Hari','Analyst',63000),
(28,'Anu','Officer',52000),
(29,'Murali','Manager',88000),
(30,'Reshma','Cashier',47000),
(31,'Dinesh','Analyst',64000),
(32,'Monica','Officer',53000),
(33,'Prakash','Manager',89000),
(34,'Janani','Cashier',48000),
(35,'Senthil','Analyst',65000),
(36,'Kavya','Officer',54000),
(37,'Naveen','Manager',90000),
(38,'Madhavi','Cashier',49000),
(39,'Ashok','Analyst',66000),
(40,'Divya','Officer',55000),
(41,'Ravi','Manager',91000),
(42,'Shalini','Cashier',50000),
(43,'Ajith','Analyst',67000),
(44,'Keerthi','Officer',56000),
(45,'Manoj','Manager',92000),
(46,'Asha','Cashier',51000),
(47,'Pradeep','Analyst',68000),
(48,'Nisha','Officer',57000),
(49,'Ramesh','Manager',93000),
(50,'Deepika','Cashier',52000);



INSERT INTO transactions(account_id,transaction_type,amount,transaction_date,transaction_status,location)
VALUES
(1,'Transfer',5000,'2026-05-01 10:00:00','Success','Chennai'),
(2,'Withdrawal',12000,'2026-05-01 10:15:00','Failed','Bangalore'),
(3,'Deposit',15000,'2026-05-01 10:30:00','Success','Hyderabad'),
(4,'Transfer',95000,'2026-05-01 10:45:00','Success','Mumbai'),
(5,'Withdrawal',3000,'2026-05-01 11:00:00','Success','Delhi'),
(6,'Deposit',25000,'2026-05-01 11:15:00','Success','Pune'),
(7,'Transfer',87000,'2026-05-01 11:30:00','Success','Kolkata'),
(8,'Withdrawal',4000,'2026-05-01 11:45:00','Failed','Chennai'),
(9,'Deposit',18000,'2026-05-01 12:00:00','Success','Bangalore'),
(10,'Transfer',99000,'2026-05-01 12:15:00','Success','Hyderabad'),
(11,'Withdrawal',7000,'2026-05-01 12:30:00','Success','Mumbai'),
(12,'Deposit',22000,'2026-05-01 12:45:00','Success','Delhi'),
(13,'Transfer',105000,'2026-05-01 01:00:00','Success','Pune'),
(14,'Withdrawal',5000,'2026-05-01 01:15:00','Failed','Kolkata'),
(15,'Deposit',27000,'2026-05-01 01:30:00','Success','Chennai'),
(16,'Transfer',76000,'2026-05-01 01:45:00','Success','Bangalore'),
(17,'Withdrawal',6500,'2026-05-01 02:00:00','Success','Hyderabad'),
(18,'Deposit',19500,'2026-05-01 02:15:00','Success','Mumbai'),
(19,'Transfer',112000,'2026-05-01 02:30:00','Success','Delhi'),
(20,'Withdrawal',3500,'2026-05-01 02:45:00','Failed','Pune'),
(21,'Deposit',21000,'2026-05-01 03:00:00','Success','Kolkata'),
(22,'Transfer',85000,'2026-05-01 03:15:00','Success','Chennai'),
(23,'Withdrawal',4800,'2026-05-01 03:30:00','Success','Bangalore'),
(24,'Deposit',33000,'2026-05-01 03:45:00','Success','Hyderabad'),
(25,'Transfer',94000,'2026-05-01 04:00:00','Success','Mumbai'),
(26,'Withdrawal',5300,'2026-05-01 04:15:00','Failed','Delhi'),
(27,'Deposit',29000,'2026-05-01 04:30:00','Success','Pune'),
(28,'Transfer',89000,'2026-05-01 04:45:00','Success','Kolkata'),
(29,'Withdrawal',6100,'2026-05-01 05:00:00','Success','Chennai'),
(30,'Deposit',26000,'2026-05-01 05:15:00','Success','Bangalore'),
(31,'Transfer',98000,'2026-05-01 05:30:00','Success','Hyderabad'),
(32,'Withdrawal',4200,'2026-05-01 05:45:00','Failed','Mumbai'),
(33,'Deposit',31000,'2026-05-01 06:00:00','Success','Delhi'),
(34,'Transfer',92000,'2026-05-01 06:15:00','Success','Pune'),
(35,'Withdrawal',5700,'2026-05-01 06:30:00','Success','Kolkata'),
(36,'Deposit',24000,'2026-05-01 06:45:00','Success','Chennai'),
(37,'Transfer',87000,'2026-05-01 07:00:00','Success','Bangalore'),
(38,'Withdrawal',3900,'2026-05-01 07:15:00','Failed','Hyderabad'),
(39,'Deposit',28000,'2026-05-01 07:30:00','Success','Mumbai'),
(40,'Transfer',101000,'2026-05-01 07:45:00','Success','Delhi'),
(41,'Withdrawal',4500,'2026-05-01 08:00:00','Success','Pune'),
(42,'Deposit',35000,'2026-05-01 08:15:00','Success','Kolkata'),
(43,'Transfer',97000,'2026-05-01 08:30:00','Success','Chennai'),
(44,'Withdrawal',6200,'2026-05-01 08:45:00','Failed','Bangalore'),
(45,'Deposit',37000,'2026-05-01 09:00:00','Success','Hyderabad'),
(46,'Transfer',109000,'2026-05-01 09:15:00','Success','Mumbai'),
(47,'Withdrawal',5100,'2026-05-01 09:30:00','Success','Delhi'),
(48,'Deposit',32000,'2026-05-01 09:45:00','Success','Pune'),
(49,'Transfer',93000,'2026-05-01 10:00:00','Success','Kolkata'),
(50,'Withdrawal',6800,'2026-05-01 10:15:00','Failed','Chennai');




INSERT INTO fraud_alerts(transaction_id,fraud_reason,severity,alert_date)
VALUES
(2,'Failed Withdrawal Attempt','Medium','2026-05-01 10:20:00'),
(4,'High Amount Transfer','High','2026-05-01 10:50:00'),
(7,'Suspicious Transfer','High','2026-05-01 11:35:00'),
(8,'Multiple Failed Attempts','Medium','2026-05-01 11:50:00'),
(10,'Large Transfer Detected','High','2026-05-01 12:20:00'),
(13,'Unusual Amount','High','2026-05-01 01:05:00'),
(14,'ATM Failure','Low','2026-05-01 01:20:00'),
(16,'Location Mismatch','Medium','2026-05-01 01:50:00'),
(19,'Fraudulent Transfer','High','2026-05-01 02:35:00'),
(20,'Failed Withdrawal','Low','2026-05-01 02:50:00'),
(22,'Suspicious Activity','Medium','2026-05-01 03:20:00'),
(25,'High Risk Transfer','High','2026-05-01 04:05:00'),
(26,'Repeated Failure','Medium','2026-05-01 04:20:00'),
(28,'Unusual Login Pattern','Low','2026-05-01 04:50:00'),
(31,'Large Transfer','High','2026-05-01 05:35:00'),
(32,'Failed ATM Access','Low','2026-05-01 05:50:00'),
(34,'Suspicious Transfer','High','2026-05-01 06:20:00'),
(37,'Different Location','Medium','2026-05-01 07:05:00'),
(38,'Failed Withdrawal','Low','2026-05-01 07:20:00'),
(40,'Huge Transaction','High','2026-05-01 07:50:00');




INSERT INTO login_activity(customer_id,login_time,ip_address,login_status)
VALUES
(1,'2026-05-01 08:00:00','192.168.1.1','Success'),
(2,'2026-05-01 08:05:00','192.168.1.2','Failed'),
(3,'2026-05-01 08:10:00','192.168.1.3','Success'),
(4,'2026-05-01 08:15:00','192.168.1.4','Failed'),
(5,'2026-05-01 08:20:00','192.168.1.5','Success'),
(6,'2026-05-01 08:25:00','192.168.1.6','Success'),
(7,'2026-05-01 08:30:00','192.168.1.7','Failed'),
(8,'2026-05-01 08:35:00','192.168.1.8','Success'),
(9,'2026-05-01 08:40:00','192.168.1.9','Failed'),
(10,'2026-05-01 08:45:00','192.168.1.10','Success'),
(11,'2026-05-01 08:50:00','192.168.1.11','Success'),
(12,'2026-05-01 08:55:00','192.168.1.12','Failed'),
(13,'2026-05-01 09:00:00','192.168.1.13','Success'),
(14,'2026-05-01 09:05:00','192.168.1.14','Failed'),
(15,'2026-05-01 09:10:00','192.168.1.15','Success'),
(16,'2026-05-01 09:15:00','192.168.1.16','Success'),
(17,'2026-05-01 09:20:00','192.168.1.17','Failed'),
(18,'2026-05-01 09:25:00','192.168.1.18','Success'),
(19,'2026-05-01 09:30:00','192.168.1.19','Failed'),
(20,'2026-05-01 09:35:00','192.168.1.20','Success'),
(21,'2026-05-01 09:40:00','192.168.1.21','Success'),
(22,'2026-05-01 09:45:00','192.168.1.22','Failed'),
(23,'2026-05-01 09:50:00','192.168.1.23','Success'),
(24,'2026-05-01 09:55:00','192.168.1.24','Failed'),
(25,'2026-05-01 10:00:00','192.168.1.25','Success');

INSERT INTO atm_transactions(account_id,atm_location,withdrawal_amount,transaction_time)
VALUES
(1,'Chennai ATM',5000,'2026-05-01 09:00:00'),
(2,'Bangalore ATM',7000,'2026-05-01 09:10:00'),
(3,'Hyderabad ATM',6000,'2026-05-01 09:20:00'),
(4,'Mumbai ATM',8000,'2026-05-01 09:30:00'),
(5,'Delhi ATM',9000,'2026-05-01 09:40:00'),
(6,'Pune ATM',4000,'2026-05-01 09:50:00'),
(7,'Kolkata ATM',10000,'2026-05-01 10:00:00'),
(8,'Chennai ATM',3000,'2026-05-01 10:10:00'),
(9,'Bangalore ATM',7500,'2026-05-01 10:20:00'),
(10,'Hyderabad ATM',8500,'2026-05-01 10:30:00'),
(11,'Mumbai ATM',6500,'2026-05-01 10:40:00'),
(12,'Delhi ATM',5000,'2026-05-01 10:50:00'),
(13,'Pune ATM',9200,'2026-05-01 11:00:00'),
(14,'Kolkata ATM',4300,'2026-05-01 11:10:00'),
(15,'Chennai ATM',5100,'2026-05-01 11:20:00'),
(16,'Bangalore ATM',6100,'2026-05-01 11:30:00'),
(17,'Hyderabad ATM',7300,'2026-05-01 11:40:00'),
(18,'Mumbai ATM',8200,'2026-05-01 11:50:00'),
(19,'Delhi ATM',9100,'2026-05-01 12:00:00'),
(20,'Pune ATM',3000,'2026-05-01 12:10:00'),
(21,'Kolkata ATM',4700,'2026-05-01 12:20:00'),
(22,'Chennai ATM',5800,'2026-05-01 12:30:00'),
(23,'Bangalore ATM',6900,'2026-05-01 12:40:00'),
(24,'Hyderabad ATM',7200,'2026-05-01 12:50:00'),
(25,'Mumbai ATM',8300,'2026-05-01 01:00:00'),
(26,'Delhi ATM',9100,'2026-05-01 01:10:00'),
(27,'Pune ATM',3200,'2026-05-01 01:20:00'),
(28,'Kolkata ATM',4600,'2026-05-01 01:30:00'),
(29,'Chennai ATM',5500,'2026-05-01 01:40:00'),
(30,'Bangalore ATM',6800,'2026-05-01 01:50:00'),
(31,'Hyderabad ATM',7100,'2026-05-01 02:00:00'),
(32,'Mumbai ATM',8200,'2026-05-01 02:10:00'),
(33,'Delhi ATM',9300,'2026-05-01 02:20:00'),
(34,'Pune ATM',3500,'2026-05-01 02:30:00'),
(35,'Kolkata ATM',4800,'2026-05-01 02:40:00'),
(36,'Chennai ATM',5700,'2026-05-01 02:50:00'),
(37,'Bangalore ATM',6900,'2026-05-01 03:00:00'),
(38,'Hyderabad ATM',7400,'2026-05-01 03:10:00'),
(39,'Mumbai ATM',8500,'2026-05-01 03:20:00'),
(40,'Delhi ATM',9600,'2026-05-01 03:30:00'),
(41,'Pune ATM',3800,'2026-05-01 03:40:00'),
(42,'Kolkata ATM',4900,'2026-05-01 03:50:00'),
(43,'Chennai ATM',6100,'2026-05-01 04:00:00'),
(44,'Bangalore ATM',7300,'2026-05-01 04:10:00'),
(45,'Hyderabad ATM',8200,'2026-05-01 04:20:00'),
(46,'Mumbai ATM',9400,'2026-05-01 04:30:00'),
(47,'Delhi ATM',10500,'2026-05-01 04:40:00'),
(48,'Pune ATM',4100,'2026-05-01 04:50:00'),
(49,'Kolkata ATM',5300,'2026-05-01 05:00:00'),
(50,'Chennai ATM',6200,'2026-05-01 05:10:00');

INSERT INTO credit_cards(customer_id,card_number,card_type,expiry_date)
VALUES
(1,'4111111111110001','Visa','2028-12-31'),
(2,'4111111111110002','MasterCard','2027-11-30'),
(3,'4111111111110003','RuPay','2029-10-31'),
(4,'4111111111110004','Visa','2028-09-30'),
(5,'4111111111110005','MasterCard','2027-08-31'),
(6,'4111111111110006','RuPay','2029-07-31'),
(7,'4111111111110007','Visa','2028-06-30'),
(8,'4111111111110008','MasterCard','2027-05-31'),
(9,'4111111111110009','RuPay','2029-04-30'),
(10,'4111111111110010','Visa','2028-03-31'),
(11,'4111111111110011','MasterCard','2027-02-28'),
(12,'4111111111110012','RuPay','2029-01-31'),
(13,'4111111111110013','Visa','2028-12-31'),
(14,'4111111111110014','MasterCard','2027-11-30'),
(15,'4111111111110015','RuPay','2029-10-31'),
(16,'4111111111110016','Visa','2028-09-30'),
(17,'4111111111110017','MasterCard','2027-08-31'),
(18,'4111111111110018','RuPay','2029-07-31'),
(19,'4111111111110019','Visa','2028-06-30'),
(20,'4111111111110020','MasterCard','2027-05-31'),
(21,'4111111111110021','RuPay','2029-04-30'),
(22,'4111111111110022','Visa','2028-03-31'),
(23,'4111111111110023','MasterCard','2027-02-28'),
(24,'4111111111110024','RuPay','2029-01-31'),
(25,'4111111111110025','Visa','2028-12-31'),
(26,'4111111111110026','MasterCard','2027-11-30'),
(27,'4111111111110027','RuPay','2029-10-31'),
(28,'4111111111110028','Visa','2028-09-30'),
(29,'4111111111110029','MasterCard','2027-08-31'),
(30,'4111111111110030','RuPay','2029-07-31'),
(31,'4111111111110031','Visa','2028-06-30'),
(32,'4111111111110032','MasterCard','2027-05-31'),
(33,'4111111111110033','RuPay','2029-04-30'),
(34,'4111111111110034','Visa','2028-03-31'),
(35,'4111111111110035','MasterCard','2027-02-28'),
(36,'4111111111110036','RuPay','2029-01-31'),
(37,'4111111111110037','Visa','2028-12-31'),
(38,'4111111111110038','MasterCard','2027-11-30'),
(39,'4111111111110039','RuPay','2029-10-31'),
(40,'4111111111110040','Visa','2028-09-30'),
(41,'4111111111110041','MasterCard','2027-08-31'),
(42,'4111111111110042','RuPay','2029-07-31'),
(43,'4111111111110043','Visa','2028-06-30'),
(44,'4111111111110044','MasterCard','2027-05-31'),
(45,'4111111111110045','RuPay','2029-04-30'),
(46,'4111111111110046','Visa','2028-03-31'),
(47,'4111111111110047','MasterCard','2027-02-28'),
(48,'4111111111110048','RuPay','2029-01-31'),
(49,'4111111111110049','Visa','2028-12-31'),
(50,'4111111111110050','MasterCard','2027-11-30');

INSERT INTO card_transactions(card_id,merchant_name,amount,transaction_date)
VALUES
(1,'Amazon',5000,'2026-05-02 10:00:00'),
(2,'Flipkart',7000,'2026-05-02 10:10:00'),
(3,'Swiggy',1200,'2026-05-02 10:20:00'),
(4,'Zomato',1500,'2026-05-02 10:30:00'),
(5,'Myntra',4500,'2026-05-02 10:40:00'),
(6,'Ajio',3500,'2026-05-02 10:50:00'),
(7,'Reliance Digital',9500,'2026-05-02 11:00:00'),
(8,'BigBasket',2200,'2026-05-02 11:10:00'),
(9,'Amazon',6400,'2026-05-02 11:20:00'),
(10,'Flipkart',7100,'2026-05-02 11:30:00');


INSERT INTO loans
(loan_id, customer_id, loan_type, loan_amount, loan_status)
VALUES
(1, 5, 'Home Loan', 500000.00, 'Approved'),
(2, 8, 'Car Loan', 300000.00, 'Pending'),
(3, 12, 'Education Loan', 200000.00, 'Approved'),
(4, 15, 'Personal Loan', 150000.00, 'Rejected'),
(5, 2, 'Business Loan', 800000.00, 'Approved'),
(6, 18, 'Gold Loan', 100000.00, 'Approved'),
(7, 21, 'Home Loan', 650000.00, 'Pending'),
(8, 9, 'Car Loan', 350000.00, 'Approved'),
(9, 25, 'Education Loan', 250000.00, 'Approved'),
(10, 6, 'Personal Loan', 120000.00, 'Rejected'),

(11, 14, 'Business Loan', 900000.00, 'Approved'),
(12, 30, 'Gold Loan', 110000.00, 'Pending'),
(13, 4, 'Home Loan', 700000.00, 'Approved'),
(14, 17, 'Car Loan', 400000.00, 'Approved'),
(15, 10, 'Education Loan', 180000.00, 'Pending'),
(16, 28, 'Personal Loan', 160000.00, 'Approved'),
(17, 35, 'Business Loan', 750000.00, 'Rejected'),
(18, 1, 'Gold Loan', 95000.00, 'Approved'),
(19, 32, 'Home Loan', 850000.00, 'Approved'),
(20, 11, 'Car Loan', 320000.00, 'Pending'),

(21, 26, 'Education Loan', 220000.00, 'Approved'),
(22, 7, 'Personal Loan', 140000.00, 'Approved'),
(23, 13, 'Business Loan', 1000000.00, 'Approved'),
(24, 19, 'Gold Loan', 120000.00, 'Rejected'),
(25, 24, 'Home Loan', 600000.00, 'Approved'),
(26, 3, 'Car Loan', 280000.00, 'Approved'),
(27, 16, 'Education Loan', 260000.00, 'Pending'),
(28, 22, 'Personal Loan', 175000.00, 'Approved'),
(29, 29, 'Business Loan', 820000.00, 'Approved'),
(30, 20, 'Gold Loan', 105000.00, 'Approved'),

(31, 27, 'Home Loan', 920000.00, 'Pending'),
(32, 31, 'Car Loan', 370000.00, 'Approved'),
(33, 34, 'Education Loan', 210000.00, 'Approved'),
(34, 36, 'Personal Loan', 130000.00, 'Rejected'),
(35, 23, 'Business Loan', 970000.00, 'Approved'),
(36, 37, 'Gold Loan', 98000.00, 'Approved'),
(37, 38, 'Home Loan', 780000.00, 'Approved'),
(38, 39, 'Car Loan', 340000.00, 'Pending'),
(39, 40, 'Education Loan', 240000.00, 'Approved'),
(40, 41, 'Personal Loan', 165000.00, 'Approved'),

(41, 42, 'Business Loan', 880000.00, 'Approved'),
(42, 43, 'Gold Loan', 115000.00, 'Pending');

delete from beneficiaries
INSERT INTO beneficiaries
(account_id, beneficiary_name, bank_name)
VALUES
(1, 'Arun Kumar', 'HDFC Bank'),
(2, 'Priya Sharma', 'ICICI Bank'),
(3, 'Rahul Verma', 'Axis Bank'),
(4, 'Sneha Reddy', 'State Bank of India'),
(5, 'Karthik Raj', 'Canara Bank'),
(6, 'Divya Nair', 'Indian Bank'),
(7, 'Vijay Kumar', 'Kotak Mahindra Bank'),
(8, 'Anitha Rao', 'Punjab National Bank'),
(9, 'Suresh Babu', 'Union Bank'),
(10, 'Meena Das', 'Bank of Baroda'),

(11, 'Rakesh Singh', 'HDFC Bank'),
(12, 'Lavanya Devi', 'ICICI Bank'),
(13, 'Ajith Kumar', 'Axis Bank'),
(14, 'Pooja Mehta', 'State Bank of India'),
(15, 'Manoj Patel', 'Canara Bank'),
(16, 'Nisha Gupta', 'Indian Overseas Bank'),
(17, 'Hari Prasad', 'Kotak Mahindra Bank'),
(18, 'Keerthi S', 'Indian Bank'),
(19, 'Vinod Kumar', 'Punjab National Bank'),
(20, 'Asha Rani', 'Union Bank'),

(21, 'Deepak Jain', 'Bank of India'),
(22, 'Swathi R', 'HDFC Bank'),
(23, 'Rajeshwari T', 'ICICI Bank'),
(24, 'Praveen K', 'Axis Bank'),
(25, 'Sanjay Kumar', 'State Bank of India'),
(26, 'Bhavana S', 'Canara Bank'),
(27, 'Rohit Sharma', 'Indian Bank'),
(28, 'Gayathri P', 'Kotak Mahindra Bank'),
(29, 'Ashok Kumar', 'Union Bank'),
(30, 'Rekha Devi', 'Bank of Baroda');



INSERT INTO otp_verification(customer_id,otp_code,verification_status,sent_time)
VALUES
(1,'1234','Verified','2026-05-01 08:00:00'),
(2,'5678','Failed','2026-05-01 08:05:00'),
(3,'4321','Verified','2026-05-01 08:10:00'),
(4,'8765','Verified','2026-05-01 08:15:00'),
(5,'9988','Failed','2026-05-01 08:20:00'),
(6,'4455','Verified','2026-05-01 08:25:00'),
(7,'7788','Verified','2026-05-01 08:30:00'),
(8,'2211','Failed','2026-05-01 08:35:00'),
(9,'6543','Verified','2026-05-01 08:40:00'),
(10,'1111','Verified','2026-05-01 08:45:00'),
(11,'2222','Failed','2026-05-01 08:50:00'),
(12,'3333','Verified','2026-05-01 08:55:00'),
(13,'4444','Verified','2026-05-01 09:00:00'),
(14,'5555','Failed','2026-05-01 09:05:00'),
(15,'6666','Verified','2026-05-01 09:10:00'),
(16,'7777','Verified','2026-05-01 09:15:00'),
(17,'8888','Failed','2026-05-01 09:20:00'),
(18,'9999','Verified','2026-05-01 09:25:00'),
(19,'1357','Verified','2026-05-01 09:30:00'),
(20,'2468','Failed','2026-05-01 09:35:00'),
(21,'1212','Verified','2026-05-01 09:40:00'),
(22,'3434','Verified','2026-05-01 09:45:00'),
(23,'5656','Failed','2026-05-01 09:50:00'),
(24,'7878','Verified','2026-05-01 09:55:00'),
(25,'9090','Verified','2026-05-01 10:00:00'),
(26,'1122','Failed','2026-05-01 10:05:00'),
(27,'3344','Verified','2026-05-01 10:10:00'),
(28,'5566','Verified','2026-05-01 10:15:00'),
(29,'7789','Failed','2026-05-01 10:20:00'),
(30,'9900','Verified','2026-05-01 10:25:00'),
(31,'1020','Verified','2026-05-01 10:30:00'),
(32,'3040','Failed','2026-05-01 10:35:00'),
(33,'5060','Verified','2026-05-01 10:40:00'),
(34,'7080','Verified','2026-05-01 10:45:00'),
(35,'9010','Failed','2026-05-01 10:50:00'),
(36,'2233','Verified','2026-05-01 10:55:00'),
(37,'4456','Verified','2026-05-01 11:00:00'),
(38,'6677','Failed','2026-05-01 11:05:00'),
(39,'8899','Verified','2026-05-01 11:10:00'),
(40,'1001','Verified','2026-05-01 11:15:00'),
(41,'2002','Failed','2026-05-01 11:20:00'),
(42,'3003','Verified','2026-05-01 11:25:00'),
(43,'4004','Verified','2026-05-01 11:30:00'),
(44,'5005','Failed','2026-05-01 11:35:00'),
(45,'6006','Verified','2026-05-01 11:40:00'),
(46,'7007','Verified','2026-05-01 11:45:00'),
(47,'8008','Failed','2026-05-01 11:50:00'),
(48,'9009','Verified','2026-05-01 11:55:00'),
(49,'1112','Verified','2026-05-01 12:00:00'),
(50,'1314','Failed','2026-05-01 12:05:00');

INSERT INTO audit_logs(account_id,activity,activity_time)
VALUES
(1,'Password Changed','2026-05-01 07:00:00'),
(2,'Large Transaction Attempt','2026-05-01 07:05:00'),
(3,'New Beneficiary Added','2026-05-01 07:10:00'),
(4,'Login From New Device','2026-05-01 07:15:00'),
(5,'Account Locked','2026-05-01 07:20:00'),
(6,'OTP Verification Failed','2026-05-01 07:25:00'),
(7,'ATM Withdrawal','2026-05-01 07:30:00'),
(8,'Credit Card Payment','2026-05-01 07:35:00'),
(9,'Loan Payment Completed','2026-05-01 07:40:00'),
(10,'Password Reset','2026-05-01 07:45:00'),
(11,'Mobile Number Updated','2026-05-01 07:50:00'),
(12,'Address Changed','2026-05-01 07:55:00'),
(13,'High Value Transfer','2026-05-01 08:00:00'),
(14,'Beneficiary Deleted','2026-05-01 08:05:00'),
(15,'ATM PIN Changed','2026-05-01 08:10:00'),
(16,'Failed Login Attempt','2026-05-01 08:15:00'),
(17,'Suspicious Activity Detected','2026-05-01 08:20:00'),
(18,'Cheque Book Requested','2026-05-01 08:25:00'),
(19,'Credit Card Blocked','2026-05-01 08:30:00'),
(20,'Account Activated','2026-05-01 08:35:00'),
(21,'Internet Banking Enabled','2026-05-01 08:40:00'),
(22,'Fund Transfer Completed','2026-05-01 08:45:00'),
(23,'Cash Deposit','2026-05-01 08:50:00'),
(24,'KYC Updated','2026-05-01 08:55:00'),
(25,'Debit Card Issued','2026-05-01 09:00:00'),
(26,'Failed OTP Verification','2026-05-01 09:05:00'),
(27,'International Transaction','2026-05-01 09:10:00'),
(28,'Email Updated','2026-05-01 09:15:00'),
(29,'Loan Approved','2026-05-01 09:20:00'),
(30,'Account Statement Downloaded','2026-05-01 09:25:00'),
(31,'Password Changed','2026-05-01 09:30:00'),
(32,'Large Transaction Attempt','2026-05-01 09:35:00'),
(33,'New Beneficiary Added','2026-05-01 09:40:00'),
(34,'Login From New Device','2026-05-01 09:45:00'),
(35,'Account Locked','2026-05-01 09:50:00'),
(36,'OTP Verification Failed','2026-05-01 09:55:00'),
(37,'ATM Withdrawal','2026-05-01 10:00:00'),
(38,'Credit Card Payment','2026-05-01 10:05:00'),
(39,'Loan Payment Completed','2026-05-01 10:10:00'),
(40,'Password Reset','2026-05-01 10:15:00'),
(41,'Mobile Number Updated','2026-05-01 10:20:00'),
(42,'Address Changed','2026-05-01 10:25:00'),
(43,'High Value Transfer','2026-05-01 10:30:00'),
(44,'Beneficiary Deleted','2026-05-01 10:35:00'),
(45,'ATM PIN Changed','2026-05-01 10:40:00'),
(46,'Failed Login Attempt','2026-05-01 10:45:00'),
(47,'Suspicious Activity Detected','2026-05-01 10:50:00'),
(48,'Cheque Book Requested','2026-05-01 10:55:00'),
(49,'Credit Card Blocked','2026-05-01 11:00:00'),
(50,'Account Activated','2026-05-01 11:05:00');



SELECT *
FROM accounts
WHERE account_type='Savings';

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT AVG(balance) AS average_balance
FROM accounts;


SELECT COUNT(*) AS failed_logins
FROM login_activity
WHERE login_status='Failed';


SELECT c.first_name,a.account_number
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;


SELECT c.first_name,t.transaction_type,t.amount
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN transactions t
ON a.account_id = t.account_id;


SELECT branch_id,COUNT(*) AS total_accounts
FROM accounts
GROUP BY branch_id;


SELECT location,SUM(amount) AS total_amount
FROM transactions
GROUP BY location;


SELECT c.first_name,a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
WHERE a.balance = (
    SELECT MAX(balance)
    FROM accounts
);


SELECT DISTINCT c.first_name,l.login_status
FROM customers c
JOIN login_activity l
ON c.customer_id = l.customer_id
WHERE l.login_status='Failed';


SELECT customer_id,balance,
RANK() OVER(ORDER BY balance DESC) AS balance_rank
FROM accounts;


SELECT *
FROM transactions
ORDER BY amount DESC
LIMIT 5;


SELECT branch_id,COUNT(*) AS total_accounts
FROM accounts
GROUP BY branch_id
ORDER BY total_accounts DESC
LIMIT 1;


SELECT a.customer_id,COUNT(DISTINCT t.location) AS locations_used
FROM accounts a
JOIN transactions t
ON a.account_id = t.account_id
GROUP BY a.customer_id
HAVING COUNT(DISTINCT t.location) > 1;


SELECT transaction_id,amount,location
FROM transactions
WHERE amount > 90000;


SELECT e.employee_name,b.city
FROM employees e
JOIN branches b
ON e.branch_id = b.branch_id;


SELECT c.first_name,f.fraud_reason
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN transactions t
ON a.account_id = t.account_id
JOIN fraud_alerts f
ON t.transaction_id = f.transaction_id;


SELECT transaction_status,COUNT(*) AS total_transactions
FROM transactions
GROUP BY transaction_status;


SELECT transaction_id,amount,
DENSE_RANK() OVER(ORDER BY amount DESC) AS rank_no
FROM transactions;


SELECT transaction_id,amount,
SUM(amount) OVER(ORDER BY transaction_id) AS running_total
FROM transactions;


CREATE INDEX idx_transaction_amount
ON transactions(amount);


CREATE VIEW customer_account_view AS
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       a.account_number,
       a.account_type,
       a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;

SELECT * FROM customer_account_view;


CREATE VIEW transaction_view AS
SELECT t.transaction_id,
       a.account_number,
       t.transaction_type,
       t.amount,
       t.transaction_status,
       t.location
FROM transactions t
JOIN accounts a
ON t.account_id = a.account_id;

SELECT *
FROM customer_account_view
WHERE account_type='Savings';


SELECT COUNT(*) AS total_accounts
FROM customer_account_view;


SELECT *
FROM transaction_view
ORDER BY amount DESC
LIMIT 5;


SELECT c.first_name,
       c.account_number,
       t.amount
FROM customer_account_view c
JOIN transaction_view t
ON c.account_number = t.account_number;


SELECT DISTINCT c.first_name
FROM customer_account_view c
JOIN transaction_view t
ON c.account_number = t.account_number


SELECT transaction_id,
       amount,
       LEAD(amount) OVER(ORDER BY transaction_id) AS next_transaction
FROM transactions;





SELECT transaction_id,
       amount,
       LAG(amount) OVER(ORDER BY transaction_id) AS previous_transaction
FROM transactions;


SELECT transaction_id,
       amount,
       LAG(amount) OVER(ORDER BY transaction_id) AS previous_amount,
       LEAD(amount) OVER(ORDER BY transaction_id) AS next_amount
FROM transactions;




