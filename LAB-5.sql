-- Dawid 
-- Waligóra
-- 239420
-- X = D
-- Y = 239420
-- N = 0


-- Zad. 1

https://github.com/deyvo7/SQL.labs

-- Zad. 2

alter table [239420].[Customer]
add
	StartSys datetime2 generated always as row start
	default getdate() not null,

	EndSys datetime2 generated always as row end
	default '9999-12-31 23:59:59.9999999' not null,

	period for system_time(StartSys, EndSys);
GO

alter table [239420].[Customer]
set (system_versioning = on);
GO

-- Zad. 3

update [239420].[Customer]
set FirstName = 'Lili', Title = 'Ms.'
where CustomerID = 5
update [239420].[Customer]
set FirstName = 'Mike', Title = 'Mr.', LastName = 'Kowalski'
where CustomerID = 7
update [239420].[Customer]
set FirstName = 'Monica', LastName = 'Endgame'
where CustomerID = 12
update [239420].[Customer]
set LastName = 'Nowak', Title = 'Mr.'
where CustomerID = 13
update [239420].[Customer]
set Title = 'Mr.'
where CustomerID = 14
update [239420].[Customer]
set Title = 'Ms.'
where CustomerID = 15
update [239420].[Customer]
set MiddleName = 'P.'
where CustomerID = 16
update [239420].[Customer]
set CompanyName = 'Tymbark'
where CustomerID = 17
update [239420].[Customer]
set Phone = '233-251-6244'
where CustomerID = 18
update [239420].[Customer]
set FirstName = 'Janet'
where CustomerID = 19
update [239420].[Customer]
set LastName = 'Mongolian'
where CustomerID = 142
update [239420].[Customer]
set Phone = '234-567-8901'
where CustomerID =  142
update [239420].[Customer]
set FirstName = 'Boromir'
where CustomerID = 142
GO

INSERT INTO [239420].[Customer](Title, FirstName, LastName, CompanyName, Phone, PasswordHash, PasswordSalt)
VALUES ('Ms.', 'Linda', 'Drake', 'Hortex', '222-333-4444', '',''), ('Ms.', 'Patricia', 'Door', 'LadyPink', '111-222-3333', '',''),
('Ms.', 'Rachel', 'Dreen', 'BloomingDales', '777-777-7777', '',''), ('Mr.', 'Adrian', 'Dracula', 'Forest', '666-333-7777', '',''), ('Mr.', 'Ross', 'Danger', 'Dinosaur', '999-000-9999', '','')
GO

-- Zad. 4

select * from [239420].[Customer]
for system_time all
where CustomerID = 142
GO

-- Zad. 5

select * from [239420].[Customer]
for system_time as of dateadd(minute, -5, getdate()); -- zwraca nam wynik sprzed 5minut
GO

-- Zad. 6

create xml schema collection ProductSchema as N'
<xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema">

	<xs:element name="Product" type="ProductAttribute"/>

	<xs:complexType name="ProductAttribute">
		<xs:sequence>

			<xs:element name="Color" type="xs:string"/>
			<xs:element name="ListPrice" type="xs:decimal"/>
			<xs:element name="StandardCost" type="xs:decimal"/>
			<xs:element name="Weight" type="xs:decimal"/>
			<xs:element name="Size" type="xs:string"/>
			<xs:element name="Patch" type="xs:string"/>
			<xs:element name="Material" type="xs:string"/>

		</xs:sequence>
	</xs:complexType>

</xs:schema>';
GO

create table [SalesLT].[ProductAttribute]
(
	ProductID int primary key not null, 

	Products xml(ProductSchema) null,

	constraint FK_ProductAttribute_Product
	foreign key (ProductID)
	references [SalesLT].[Product](ProductID)
);
GO

-- Zad. 7

insert into [SalesLT].[ProductAttribute]
(ProductID, Products)

values

(680,
'<Product>
	<Color>Black</Color>
	<ListPrice>1200</ListPrice>
	<StandardCost>900</StandardCost>
	<Weight>15</Weight>
	<Size>M</Size>
	<Patch>Bike</Patch>
	<Material>Steel</Material>
</Product>'),

(706,
'<Product>
	<Color>Red</Color>
	<ListPrice>800</ListPrice>
	<StandardCost>500</StandardCost>
	<Weight>10</Weight>
	<Size>S</Size>
	<Patch>Helmet</Patch>
	<Material>Plastic</Material>
</Product>'),

(707,
'<Product>
	<Color>Blue</Color>
	<ListPrice>950</ListPrice>
	<StandardCost>650</StandardCost>
	<Weight>12</Weight>
	<Size>L</Size>
	<Patch>Road</Patch>
	<Material>Carbon</Material>
</Product>'),

(708,
'<Product>
	<Color>White</Color>
	<ListPrice>1500</ListPrice>
	<StandardCost>1100</StandardCost>
	<Weight>8</Weight>
	<Size>M</Size>
	<Patch>Sport</Patch>
	<Material>Aluminium</Material>
</Product>'),

(709,
'<Product>
	<Color>Green</Color>
	<ListPrice>600</ListPrice>
	<StandardCost>400</StandardCost>
	<Weight>20</Weight>
	<Size>XL</Size>
	<Patch>Touring</Patch>
	<Material>Steel</Material>
</Product>');
GO

-- Zad. 8

update [SalesLT].[ProductAttribute]
set Products.modify ('replace value of (/Product/Color/text())[1] with "dark"')
where ProductID = 680
update [SalesLT].[ProductAttribute]
set Products.modify ('replace value of (/Product/Size/text())[1] with "double"')
where ProductID = 680
update [SalesLT].[ProductAttribute]
set Products.modify ('replace value of (/Product/Patch/text())[1] with "donkey"')
where ProductID = 680
update [SalesLT].[ProductAttribute]
set Products.modify ('replace value of (/Product/Material/text())[1] with "denim"')
where ProductID = 680
update [SalesLT].[ProductAttribute]
set Products = '<Product><Color>diamond</Color><ListPrice>1431.5000</ListPrice><StandardCost>1059.3100</StandardCost><Weight>1016.04</Weight><Size>double</Size><Patch>disney</Patch><Material>denim</Material></Product>'
where ProductID = 706
update [SalesLT].[ProductAttribute]
set Products = '<Product><Color>deep</Color><ListPrice>34.9900</ListPrice><StandardCost>13.0863</StandardCost><Weight>402</Weight><Size>double</Size><Patch>donkey</Patch><Material>denim</Material></Product>'
where ProductID = 707
update [SalesLT].[ProductAttribute]
set Products = '<Product><Color>denim</Color><ListPrice>34.9900</ListPrice><StandardCost>13.0863</StandardCost><Weight>402</Weight><Size>double</Size><Patch>disney</Patch><Material>denim</Material></Product>'
where ProductID = 708
update [SalesLT].[ProductAttribute]
set Products = '<Product><Color>dark</Color><ListPrice>9.5000</ListPrice><StandardCost>3.3963</StandardCost><Weight>8005</Weight><Size>double</Size><Patch>donkey</Patch><Material>denim</Material></Product>'
where ProductID = 709
update [SalesLT].[ProductAttribute]
set Products = '<Product><Color>diamond</Color><ListPrice>9.5000</ListPrice><StandardCost>3.3963</StandardCost><Weight>8005</Weight><Size>double</Size><Patch>disney</Patch><Material>denim</Material></Product>'
where ProductID = 710
update [SalesLT].[ProductAttribute]
set Products = '<Product><Color>deep</Color><ListPrice>34.9900</ListPrice><StandardCost>13.0863</StandardCost><Weight>420</Weight><Size>double</Size><Patch>donkey</Patch><Material>denim</Material></Product>'
where ProductID = 711
GO

-- Zad. 9

declare @ProductJson nvarchar(max)
set @ProductJson =
'{
	"ProductID": 10,
	"Name": "bike",
	"Price": 1200,
	"Index": "000000"
}'
set @ProductJson = JSON_MODIFY(@ProductJson, '$.Index', '239420')
select @ProductJson
GO