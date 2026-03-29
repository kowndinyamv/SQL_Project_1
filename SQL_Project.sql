--1. Sales Analysis
--•	Total sales per year 

select year(ShipDate) as Year , sum(TotalDue) as Sales
from Sales.SalesOrderHeader
group by YEAR(ShipDate)
order by YEAR


--•	Total sales per month 

select month(ShipDate) as Month , sum(TotalDue) as Sales
from Sales.SalesOrderHeader
group by month(ShipDate)
order by Month 

--•	Top 10 selling products by quantity sold

select top 10 p.Name as Product, sum(sod.OrderQty) as Total_Quantity 
from Production.Product as p join 
Sales.SalesOrderDetail as sod on p.ProductID = sod.ProductID
group by p.Name
order by Total_Quantity desc

--•	Top 10 selling products by Revenue

select top 10 p.Name as Product, sum(sod.LineTotal) as Sales  
from Production.Product as p join 
Sales.SalesOrderDetail as sod on p.ProductID = sod.ProductID
group by p.Name
order by Sales desc

--•	Top 5 sales territories(By Revenue)

select top 5 sod.TerritoryID, st.Name, sum(sod.TotalDue) as Revenue
from Sales.SalesOrderHeader as sod join 
Sales.SalesTerritory as st on sod.TerritoryID = st.TerritoryID
group by sod.TerritoryID, st.Name
order by Revenue desc

--Top 5 Sales Territories (By Number of Orders)

select top 5 st.TerritoryID, st.Name , count(soh.SalesOrderID) as Orders
from sales.SalesTerritory as st join sales.SalesOrderHeader 
as soh on soh.TerritoryID = st.TerritoryID
group by st.TerritoryID , st.Name
order by Orders desc

--•	Sales by product category ( By Revenue)

	select pc.ProductCategoryID , pc.Name , sum(sod.LineTotal) as Revenue from Production.ProductCategory as pc
	join Production.ProductSubcategory as ps on pc.ProductCategoryID  = ps.ProductCategoryID 
	join Production.Product as p on p.ProductSubcategoryID = ps.ProductSubcategoryID 
	join sales.SalesOrderDetail as sod on sod.ProductID = p.ProductID
	group by pc.ProductCategoryID , pc.Name
	order by Revenue desc

--•	Sales by product category ( By Orders)

select pc.ProductCategoryID , pc.Name , count(sod.SalesOrderID) as Orders from Production.ProductCategory as pc
join Production.ProductSubcategory as ps on pc.ProductCategoryID  = ps.ProductCategoryID
join Production.Product as p on ps.ProductSubcategoryID = p.ProductSubcategoryID
join Sales.SalesOrderDetail as sod on p.ProductID = sod.ProductID
group by pc.ProductCategoryID , pc.Name
order by Orders desc

--•	Sales by sub-category (by Revenue)

select ps.ProductSubcategoryID, ps.Name, sum(sod.LineTotal) as Sales from Production.ProductSubcategory as ps
join Production.Product as p on p.ProductSubcategoryID = ps.ProductSubcategoryID
join sales.SalesOrderDetail as sod on sod.ProductID = p.ProductID
group by ps.ProductSubcategoryID, ps.Name
order by Sales desc

--•	Sales by sub-category (by Orders)

select ps.ProductCategoryID, ps.Name, count(sod.SalesOrderID) as Orders from Production.ProductSubcategory as ps
join Production.Product as p on p.ProductSubcategoryID = ps.ProductSubcategoryID
join Sales.SalesOrderDetail as sod on sod.ProductID = p.ProductID
group by ps.ProductCategoryID, ps.Name
order by Orders desc

--********************************************************************************************--

--2. Customer Analysis
--•	Number of customers

select count(CustomerID) as Count_of_customers from Sales.Customer

--•	Number of Individual Customers

select count(CustomerID) as Count_of_customers from Sales.Customer
where PersonID is Not null

--•	Number of Store customers

select count(CustomerID) as Count_of_customers from Sales.Customer
where StoreID is Not null

--•	Top 10 customers by purchase amount

select top 10 (p.FirstName+ +p.MiddleName+ +p.LastName)as Name, c.CustomerID, SUM(soh.TotalDue) as purchases from person.Person as p
join sales.Customer as c on p.BusinessEntityID = c.PersonID
join sales.SalesOrderHeader as soh on soh.TerritoryID = c.TerritoryID
where (p.FirstName+ +p.MiddleName+ +p.LastName) is not null
group by (p.FirstName+ +p.MiddleName+ +p.LastName) , c.CustomerID
order by purchases desc

--•	Top 10 customers by purchase amount by customer type

select (p.FirstName+ +p.MiddleName+ +p.LastName) as Name, c.CustomerID ,
case
	when PersonID is not null then 'Individual'
	when StoreID is not null then 'Store'
end as CustomerType,
	SUM(TotalDue) as purchases from Person.Person as p
join Sales.Customer as c on p.BusinessEntityID = c.PersonID
join Sales.SalesOrderHeader as soh on soh.TerritoryID = c.TerritoryID

--•	Customers who purchased more than 5 times

select c.CustomerID, COUNT(soh.SalesOrderID) as no_of_orders from sales.Customer as c
join Sales.SalesOrderHeader as soh on c.CustomerID = soh.CustomerID
group by c.CustomerID
having COUNT(soh.SalesOrderID) > 5
order by no_of_orders desc

--•	Customer-wise total purchase

select c.CustomerID, SUM(soh.TotalDue) as Total_purchases from sales.Customer as c
join sales.SalesOrderHeader as soh on c.CustomerID = soh.CustomerID
group by c.CustomerID
order by Total_purchases desc

--****************************************************************************************************--

--3. Product Analysis
--•	Most sold products (By Revenue)

select top 10 p.ProductID , p.Name , sum(sod.LineTotal) as Sales from Production.Product as p
join sales.SalesOrderDetail as sod on p.ProductID = sod.ProductID
group by p.ProductID, p.Name
order by Sales desc

--•	Most sold products (By Orders)

select top 10 p.ProductID , p.Name , count(sod.OrderQty) as No_of_Orders from Production.Product as p
join sales.SalesOrderDetail as sod on p.ProductID = sod.ProductID
group by p.ProductID, p.Name
order by No_of_Orders desc

--•	Least sold products (By Revenue)

select top 10 p.ProductID, p.Name , sum(sod.LineTotal) as Sales from Production.Product as p
join sales.SalesOrderDetail as sod on p.ProductID = sod.ProductID
group by p.ProductID, p.Name
order by Sales

--•	Least sold products (By orders)

select top 10 p.ProductID, p.Name ,Count(sod.OrderQty) as Orders from production.Product as p
join Sales.SalesOrderDetail as sod on p.ProductID = sod.ProductID
group by p.ProductID, p.Name
order by Orders

--•	Revenue by category

select pc.ProductCategoryID, pc.Name, sum(sod.LineTotal) as Revenue from Production.ProductCategory as pc
join Production.ProductSubcategory as psub on pc.ProductCategoryID = psub.ProductCategoryID
join Production.Product as p on p.ProductSubcategoryID = psub.ProductSubcategoryID
join Sales.SalesOrderDetail as sod on sod.ProductID = p.ProductID
group by pc.ProductCategoryID , pc.Name
order by Revenue

--************************************************************************************************************--

--4. Employee / Salesperson Performance
--•	Sales by each salesperson 

select (p.FirstName+ +p.MiddleName+ +p.LastName) as Sales_Person_Name, soh.SalesPersonID , sum(soh.TotalDue) as Sales from person.person as p
join sales.SalesPerson as sp on p.BusinessEntityID = sp.BusinessEntityID
join sales.SalesOrderHeader as soh on sp.TerritoryID = soh.TerritoryID
where SalesPersonID is not null
group by (p.FirstName+ +p.MiddleName+ +p.LastName), soh.SalesPersonID
order by Sales

--•	Top performing salesperson (By Revenue) 

select (p.FirstName+p.MiddleName+p.LastName) as Sales_Person_Name, soh.SalesPersonID , sum(soh.TotalDue) as Sales from person.person as p
join sales.SalesPerson as sp on p.BusinessEntityID = sp.BusinessEntityID
join sales.SalesOrderHeader as soh on sp.TerritoryID = soh.TerritoryID
where SalesPersonID is not null
group by (p.FirstName+ +p.MiddleName+ +p.LastName), soh.SalesPersonID
order by Sales desc

--•	Top performing salesperson (By Orders)

select (p.FirstName+p.MiddleName+p.LastName) as Sales_Person_Name , soh.SalesPersonID, count(sod.OrderQty) as Orders from person.Person as p
join sales.SalesPerson as sp on p.BusinessEntityID = sp.BusinessEntityID
join Sales.SalesOrderHeader as soh on sp.TerritoryID = soh.TerritoryID
join sales.SalesOrderDetail as sod on soh.SalesOrderID = sod.SalesOrderID
where SalesPersonID is not null and (p.FirstName+p.MiddleName+p.LastName) is not null
group by (p.FirstName+p.MiddleName+p.LastName), soh.SalesPersonID
order by Orders desc

--•	Sales per territory

select st.TerritoryID, st.Name, sum(soh.TotalDue) as Sales from sales.SalesTerritory as st
join sales.SalesOrderHeader as soh on st.TerritoryID = soh.TerritoryID
group by st.TerritoryID , st.Name
order by Sales desc
