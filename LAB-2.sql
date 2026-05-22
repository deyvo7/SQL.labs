-- Dawid 
-- Waligóra
-- 239420
-- X = D
-- Y = 239420
-- N = 0


-- Zad. 1

-- Tworze indeks na kolumnie ParentProductID, poniewa¿ na tej kolumnie bêdziemy wyszukiwaæ komponenty danego produktu

create index ix_productBOM_parent
on SalesLT.ProductBOM (ParentProductID)
GO

-- Tworze indeks na kolumnie ComponentProductID, poniewa¿ na tej kolumnie bêdziemy sprawdzaæ gdzie dany komponent jest u¿ywany

create index ix_productBOM_component
on SalesLT.ProductBOM (ComponentProductID)
GO

-- Zad. 2

create index ix_vendor_active
on SalesLT.Vendor (ActiveFlag)
include (Name, AccountNumber)
GO

-- Zad. 3

create index ix_ProductVendor_Product
on SalesLT.ProductVendor (ProductID)
include (VendorID, StandardPrice, AverageLeadTime);
GO 

-- indeks pokrywaj¹cy bo wyszukujemy po ProductID i zwracamy inne kolumny

select VendorID, StandardPrice, AverageLeadTime
from SalesLT.ProductVendor
where ProductID = 100;
GO 

--

create index ix_Vendor_active_filtered
on SalesLT.Vendor (VendorID)
where ActiveFlag = 1;
GO 

-- indeks filtruj¹cy bo interesuj¹ nas tylko aktywni dostawcy

select VendorID
from SalesLT.Vendor
where ActiveFlag = 1;
GO

--

create index ix_VendorPriceHistory_main
on SalesLT.VendorPriceHistory (ProductID, VendorID, QuoteDate desc)
include (Price)
GO

-- indeks do historii cen ¿eby szybciej znaleŸæ najnowsz¹ cenê

select top 1 Price
from SalesLT.VendorPriceHistory
where ProductID = 10 AND VendorID = 5
order by QuoteDate desc
GO

-- Zad. 4 

create index ix_VendorPriceHistory_fill
on SalesLT.VendorPriceHistory (VendorID, ProductID)
with (fillfactor = 75)
GO

-- Zad. 5

create table SalesLT.VendorRating (
    RatingID int identity(1,1),
    VendorID int,
    ProductID int,
    Rating int,
    Comment nvarchar(200),
    RatingDate datetime default GETDATE(),

    constraint PK_VendorRating primary key nonclustered (RatingID),
    constraint FK_VendorRating_Vendor foreign key (VendorID) references SalesLT.Vendor(VendorID),
    constraint FK_VendorRating_Product foreign key (ProductID) references SalesLT.Product(ProductID)
)
GO

-- indeks klastrowy

create clustered index ix_VendorRating_date
on SalesLT.VendorRating (RatingDate);
GO

-- indeks pokrywaj¹cy

create index ix_VendorRating_product
on SalesLT.VendorRating (ProductID)
include (Rating, VendorID);
GO

-- indkes filtruj¹cy

create index ix_VendorRating_high
on SalesLT.VendorRating (VendorID)
where Rating >= 4;
GO

-- Tabela przechowuje oceny dostawców dla produktów
-- Indeks klastrowy po dacie ¿eby ³atwo przegl¹daæ najnowsze oceny
-- Indeks pokrywaj¹cy ¿eby szybciej pobieraæ oceny produktu
-- Indeks filtruj¹cy ¿eby znaleŸæ dobrze ocenianych dostawców