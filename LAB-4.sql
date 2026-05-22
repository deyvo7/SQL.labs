-- Dawid 
-- Waligóra
-- 239420
-- X = D
-- Y = 239420
-- N = 0


-- Zad. 1

declare @Litera char(1);
declare @Cyfra int;
set @Litera = D;
set @Cyfra = 0;

select CustomerID, FirstName, LastName from SalesLT.Customer
where LastName like @Litera + '%' and CustomerID % 10 = @Cyfra;
GO

-- Zad. 2

declare @Produkty TABLE (ProductID int, Name nvarchar(50), ListPrice money);
insert into @Produkty (ProductID, Name, ListPrice)
select ProductID, Name, ListPrice from SalesLT.Product where name like '%D%';
select * from @Produkty;
GO

-- Zad. 3

select c.CustomerID, c.FirstName, c.LastName, ad.City
into #KlienciMiasta
from SalesLT.Customer c
join SalesLT.CustomerAddress cad on c.CustomerID = cad.CustomerID -- ³¹czê tabele CustomerAddress oraz Address aby mieæ potrzebne kolumny
join SalesLT.Address ad on cad.AddressID = ad.AddressID
where ad.City like 'D%';
GO
select * from #KlienciMiasta;
GO
drop table #KlienciMiasta;
GO

-- Zad. 4 

create schema Student_0 authorization dbo
GO
create table Student_0.ProduktyD (
	ProductID int,
	Name nvarchar(100),
	Category nvarchar(100),
	ListPrice money
	)
GO
insert into Student_0.ProduktyD (
	ProductID, 
	Name, 
	Category, 
	ListPrice
	)
select pr.ProductID, pr.Name, pc.Name, pr.ListPrice from SalesLT.Product pr
join SalesLT.ProductCategory pc ON pr.ProductCategoryID = pc.ProductCategoryID
where pc.Name LIKE '%D%';
GO

-- Zad. 5

declare @Podsumowanie table (
	Category nvarchar(100),
	SredniaCena money
	)
insert into @Podsumowanie(Category, SredniaCena)
select pc.Name, AVG(pr.ListPrice) as SredniaCena
from SalesLT.Product pr
join SalesLT.ProductCategory pc ON pr.ProductCategoryID = pc.ProductCategoryID -- ³¹czê tabele ProductCtegory z Product
where pc.ProductCategoryID % 10 = 0
group by pc.Name;
select * from @Podsumowanie;
GO

-- Zad. 6 

create schema "239420" authorization dbo -- cudzys³ów ¿eby nie odbiera³o jako liczbe int
GO
alter schema "239420" transfer SalesLT.Customer