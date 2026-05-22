-- Dawid 
-- Waligóra
-- 239420
-- X = D
-- Y = 239420
-- N = 0


-- Zad. 1

create type D0_surname from nvarchar(100);
GO

alter table [239420].[Customer]
alter column LastName D0_surname;
GO

-- Zad. 2

create view dbo.jsonview as
select ProductID, ListPrice
from SalesLT.Product
GO

declare @ProductInfo nvarchar(max) = N'[
	{"ProductID": 680, "NewPrice": 1200},
	{"ProductID": 706, "NewPrice": 850},
	{"ProductID": 707, "NewPrice": 999},
	{"ProductID": 708, "NewPrice": 1500},
	{"ProductID": 709, "NewPrice": 700}]'

select v.ProductID, v.ListPrice, pi.NewPrice, (pi.NewPrice - v.ListPrice) as Diff from dbo.jsonview v
inner join openjson(@ProductInfo)
with (ProductID int '$.ProductID', NewPrice money '$.NewPrice') pi on v.ProductID = pi.ProductID
GO

-- Zad. 3

create view [239420_order] as

select top 500 ProductID, Name, ListPrice from SalesLT.Product -- bez "top x" nie u¿yje order by
order by ListPrice desc
GO

-- Zad. 4

-- Widok pokazuje produkty premium, tj.  cena powy¿ej 1000,-, mo¿e byæ wykorzystany do analizy dro¿szych produktów, lub np. ich udzia³u wzglêdem ca³oœci

create view Student_0.MyLogicView as

select ProductID, Name, ListPrice from SalesLT.Product
where ListPrice >1000
GO

-- Zad. 5

-- Widok korzysta z widoku z zad. 4, uwzglêdnia natomiast jeszcze wy¿sze ceny, tj. pow¿ej 2000

create view Student_0.MyLogicView2 as

select ProductID, Name, ListPrice from Student_0.MyLogicView
where ListPrice >2000
GO