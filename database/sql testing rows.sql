
use BankSphereDB;

--Account TEST

--SET IDENTITY_INSERT Account ON;
--INSERT INTO Account (AccountID, CustomerID, AccountType, Balance, OpenDate, account_status)
--VALUES (212, 101, 'Savings',5000,'20-10-2005', 'Active');
--SET IDENTITY_INSERT Account OFF;


-- Customer TEST
--SET IDENTITY_INSERT Customer ON;
--insert into Customer (CustomerID, FirstName, LastName, Email, NationalID) values
--(109,'James','Marsden','jamemars@gmail.com','11254322119')
--SET IDENTITY_INSERT Customer OFF;

-- CardTable

--SET IDENTITY_INSERT Card_Table ON;
--insert into Card_Table values
--(401,201,'123****1101','2028-01-31',NULL)
--SET IDENTITY_INSERT Card_Table OFF;

select * from Account;