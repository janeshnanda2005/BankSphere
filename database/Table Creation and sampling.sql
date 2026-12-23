--Create Database BankSphereDB;

use BankSphereDB;

Create table Customer(CustomerID int identity(1,1) primary key,
FirstName varchar(50) not null,
LastName varchar(50) not null,
Email varchar(100) not null unique,
NationalID varchar(30) not null unique);

Create table Account(AccountID int identity(1,1) primary key,
CustomerID int,
AccountType varchar(20),
Balance decimal(15,2) check(balance>=0),
OpenDate Date,
account_status varchar(20),
Foreign key (CustomerID) References Customer(CustomerID))

create table Transactions_Bank(TransactionID int primary key identity(1,1),
AccountID int,
TransactionType varchar(20),
Amount decimal(15,2) check(amount >= 0),
TransactionDate Datetime,
RelatedAccountID int default('self'),
foreign key (AccountID) references Account(AccountID));


create table Branch(BranchID int identity(1,1) primary key,
BranchName varchar(100),
city varchar(50))

create table Card_Table(CardID int primary key identity(1,1),
AccountID int,
CardNumberMasked varchar(20),
ExpiryDate Date,
card_status varchar(20),
Foreign key (AccountID) references Account(AccountID))

 create table FraudFlag(FlagID int primary key identity(1,1),
 TransactionID int,
 Reason varchar(200),
 FlaggedOn Datetime,
 Reviewed bit default 0,
foreign key (TransactionID) references Transactions_Bank(TransactionID) 
 )

