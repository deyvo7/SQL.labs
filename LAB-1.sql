-- Dawid 
-- Waligóra
-- 239420
-- X = D
-- Y = 239420
-- N = 0


-- Zad. 1

select * from SalesLT.Customer
where LastName like 'D%'
GO

-- Zad. 2

select FirstName, LastName, EmailAddress, CustomerID from SalesLT.Customer
where CustomerID like '%0'
GO

-- Zad. 3

select Name, ListPrice, ProductNumber from SalesLT.Product 
where Name like '%D%'
order by ListPrice desc
GO

-- Zad. 4

select avg(ListPrice) as œredniaCena from SalesLT.Product
where ProductCategoryID % 10 = 0
GO

-- Zad. 5

select distinct City from SalesLT.Customer as sc
join SalesLT.CustomerAddress ca on sc.CustomerID = ca.CustomerID
join SalesLT.Address as sa on ca.AddressID = sa.AddressID
where city like 'D%'
GO
-- Zad. 6

insert into SalesLT.Customer (FirstName, LastName, CompanyName, EmailAddress, PasswordHash, PasswordSalt)
values (
	'Dawid', 
	'Waligóra', 
	'Lab0',
	'dawid.waligora@lab0.com',
	'-',
	'-');

select * from SalesLT.Customer
where EmailAddress = 'dawid.waligora@lab0.com'
GO
-- Zad. 7

insert into SalesLT.ProductCategory (Name)
values ('Special-D'), ('Extra-0')
GO

-- Zad 8

select sp.Name, sp.ProductNumber, pc.Name as CategoryName, 239420 as OwnerID
into ProductsCategories239420 from SalesLT.Product sp
join SalesLT.ProductCategory pc on sp.ProductCategoryID = pc.ProductCategoryID
where (sp.Name like 'D%D') or (pc.Name like '%D%')
GO

-- Zad 9

Select CategoryName, count(*) as IloscProduktow from ProductsCategories239420
group by CategoryName 
GO