SET IDENTITY_INSERT Transactions_Bank OFF;
ALTER TABLE Transactions_Bank ALTER COLUMN RelatedAccountID int NULL;
GO

SET IDENTITY_INSERT Customer ON;
insert into Customer (CustomerID, FirstName, LastName, Email, NationalID) values
(101,'James','Marsden','jamemars@gmail.com','11254322119'),
(102,'Peter','Parker','peterparker@gmail.com','11254322120'),
(103,'Tony','Stark','tony@gmail.com','11254562119'),
(104,'Pepper','Potts','pepper@gmail.com','11254309856'),
(105,'Thor','Odinson','odinson@gmail.com','11254400105'),
(106,'Clint','Barton','clint@gmail.com','11254400106'),
(107,'Bruce','Banner','banner@gmail.com','11254400107'),
(108,'Steve','Rogers','steve@gmail.com','11254400108'),
(109,'Natasha','Romanoff','natasha@gmail.com','11254400109'),
(110,'Barry','Allen','barry@gmail.com','11254400110');
SET IDENTITY_INSERT Customer OFF;

SET IDENTITY_INSERT Account ON;
insert into Account values
(201,101,'Savings',50000,'2024-01-15','Active'),
(202,102,'Checking',25000,'2024-03-10','Active'),
(203,103,'Savings',98000,'2024-06-05','Active'),
(204,104,'Checking',31000,'2024-09-20','Active'),
(205,105,'Savings',90000,'2025-01-10','Active'),
(206,106,'Checking',15000,'2025-02-14','Active'),
(207,107,'Savings',42000,'2025-03-20','Active'),
(208,108,'Checking',8000,'2025-04-05','Frozen'),
(209,109,'Savings',63000,'2025-05-18','Active'),
(210,110,'Checking',0,'2025-06-25','Closed');
SET IDENTITY_INSERT Account OFF;

SET IDENTITY_INSERT Transactions_Bank ON;
insert into Transactions_Bank values
(301,201,'Deposit',10000,'2026-11-02T10:00:00',NULL),
(302,202,'Withdrawal',1500,'2026-11-08T14:00:00',NULL),
(303,203,'Transfer',4000,'2026-11-15T09:30:00',201),
(304,204,'Deposit',2500,'2026-11-22T13:15:00',NULL),
(305,205,'Deposit',5000,'2026-12-01T10:00:00',NULL),
(306,206,'Withdrawal',2000,'2026-12-03T11:00:00',NULL),
(307,207,'Transfer',3000,'2026-12-05T12:00:00',205),
(308,208,'Deposit',1000,'2026-12-08T09:30:00',NULL),
(309,209,'Transfer',7000,'2026-12-10T15:45:00',206),
(310,210,'Withdrawal',500,'2025-12-12T16:20:00',NULL);
SET IDENTITY_INSERT Transactions_Bank OFF;

SET IDENTITY_INSERT Branch ON;
insert into Branch values
(1,'T Nagar','Chennai'),(2,'Bandra','Mumbai'),
(3,'Whitefield','Bengaluru'),(4,'Connaught Place','Delhi'),
(5,'Anna Nagar','Chennai'),(6,'Andheri','Mumbai'),
(7,'Koramangala','Bengaluru'),(8,'Hitech City','Hyderabad'),
(9,'Race Course','Coimbatore'),(10,'Hinjewadi','Pune');
SET IDENTITY_INSERT Branch OFF;

SET IDENTITY_INSERT Card_Table ON;
insert into Card_Table values
(401,201,'123****1101','2028-01-31','Active'),
(402,202,'876****2202','2028-02-29','Active'),
(403,203,'654****7303','2028-03-31','Active'),
(404,204,'908****4404','2028-04-30','Active'),
(405,205,'765****1105','2029-01-31','Active'),
(406,206,'127****2206','2029-02-28','Active'),
(407,207,'548****3307','2029-03-31','Active'),
(408,208,'920****4408','2029-04-30','Blocked'),
(409,209,'971****5509','2029-05-31','Active'),
(410,210,'285****6610','2026-06-30','Expired');
SET IDENTITY_INSERT Card_Table OFF;

SET IDENTITY_INSERT FraudFlag ON;
insert into FraudFlag values
(501,301,'Large deposit check','2026-11-02T10:05:00',1),
(502,302,'Unusual withdrawal time','2026-11-08T14:05:00',1),
(503,303,'Unusual transfer amount','2026-11-15T09:35:00',1),
(504,304,'Manual review requested','2026-11-22T13:20:00',1),
(505,305,'Large deposit check','2026-12-01T10:05:00',1),
(506,306,'Unusual withdrawal time','2026-12-03T11:05:00',0),
(507,307,'Unusual transfer amount','2026-12-05T12:05:00',0),
(508,308,'Frozen account activity','2026-12-08T09:35:00',0),
(509,309,'Large transfer check','2026-12-10T15:50:00',1),
(510,310,'Manual review requested','2025-12-12T16:25:00',0);
SET IDENTITY_INSERT FraudFlag OFF;