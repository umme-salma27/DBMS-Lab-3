CREATE DATABASE LAB_3
CREATE TABLE CUSTOMERS(
CustomerId int primary key,
FirstName varchar(20) not null,
LastName varchar(20) not null,
Email varchar(30) unique
);

CREATE TABLE ORDERS(
OrderId int primary key,
CustomerId int,
OrderDate DATE,
Amount DECIMAL(10,2),
Foreign key(CustomerId)references CUSTOMERS(CustomerId)
);

SELECT *FROM CUSTOMERS
SELECT *FROM ORDERS

ALTER TABLE CUSTOMERS
ADD PhoneNumber INT; 

ALTER TABLE CUSTOMERS
ALTER COLUMN EMAIL VARCHAR(50);

ALTER TABLE CUSTOMERS
DROP COLUMN PhoneNumber;

ALTER TABLE ORDERS
ADD CONSTRAINT chk_amount CHECK(Amount > 0);

EXEC sp_rename 'CUSTOMERS.Email' ,'Gmail' ,'COLUMN';

