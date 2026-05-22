-- Dawid 
-- Waligóra
-- 239420
-- X = D
-- Y = 239420
-- N = 0


-- Zad. 1

/* 
W zapytaniu mamy operacje ³¹czenia tabel JOIN, które s¹ realizowane przy u¿yciou Nested Loop oraz Hash Match w zale¿noœci od iloœci danych.
Dane sa filtorwane za pomoc¹ WHERE np. czy data dostawy nie jest null oraaz wybierane sa konkretne 3 miasta. 
Mo¿e pojawiæ siê równie¿ index scan co œwiadczy o braku odpowiednich indeksów.
Na koñcu mamy ORDER BY czyli sortowanie, w kolejnoœci od najwiêkszego (DESC), wg daty malej¹co oraz miasta rosn¹co 
*/

-- Zad. 2

/*
Tutaj równie¿ jak wy¿ej mamy operacje ³¹czenia tabel z JOIN. Brak indeksu na pewno na ProductNumber powoduje koniecznoœæ skanowania tabeli, 
co wp³ywa na wydahjnoœæ zapytania. Równie¿ brak odpowiedniego indeksu na SalesOrderDetail
*/


create index ix_Product_ProductNumber
on SalesLT.Product (ProductNumber);

-- tworzê indeks na ProductNumber, poniewa¿ jest u¿ywany w klauzuli WHERE do filtrowania danych


create index ix_SOD_ProductID
on SalesLT.SalesOrderDetail (ProductID)
include (LineTotal, UnitPrice, OrderQty);

-- tworzê indeks na ProductID, poniewa¿ jest u¿ywany w JOIN oraz do³¹czam kolumny z SELECT, aby przyspieszyæ zapytanie



-- Zad. 3

/*
Nie uda³o mi siê po³¹czyæ z serwerem za pomoc¹ SQL Server Profiler (b³¹d logowania), prawdopodobnie przez u¿ywania MS Azure. 
SQL Server Profiler s³u¿y do monitorowania zdarzeñ w bazie danych w czasie rzeczywistym, takich jak logowania u¿ytkowników.
Po ustawieniu odpowiednich filtrów mo¿liwe jest wyœwietlanie tylko zdarzeñ zwi¹zanych z audytem, co pozwala analizowaæ dostêp do bazy danych.
*/

-- Zad. 4

update statistics SalesLT.Product

/*
odœwie¿am statystyki na tabeli SalesLT.Product, poniewa¿ by³a ona najczêœciej u¿ywana podczas tego lab
a z racji jej czêstego u¿ywania statystyki mog¹ byæ nieaktualne, a ich odœwie¿enie pozwala lepiej dobraæ zapytanie
*/
