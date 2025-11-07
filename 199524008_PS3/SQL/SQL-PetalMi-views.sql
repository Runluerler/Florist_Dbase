use PetalMi;
go

-- Drop existing views if they exist to avoid conflicts
drop view if exists vw_MostDriversByDay;
drop view if exists vw_ProductsOver35Euros;
drop view if exists vw_OrdersByDayAndHour;
drop view if exists vw_DeliveryDriverStatusCount;
drop view if exists vw_ThreeRelevantProducts;
drop view if exists vw_NegativeFloristRatings;
drop view if exists vw_OrdersWithIssuesAndRatings;
drop view if exists vw_FreeEcoCustomers;
drop view if exists vw_10LeastStock;
drop view if exists vw_HighestDiscounts;
go

--------------------------------------------------------------------------------
-- View 1: vw_MostDriversByDay
--
-- Purpose: Return the day of the week with the highest number of active delivery drivers.
--------------------------------------------------------------------------------
create view vw_MostDriversByDay as
select top 1
    wd.dayOfTheWeek,
    count(distinct dd.deliveryDriverID) as DriverCount -- we use DISTINCT because a delivery driver may work in different time intervals within the same day (part-time).
from workingDays wd
inner join employeeWorkingDays ewd on wd.workingDayID = ewd.workingDayID
inner join users u on ewd.userID = u.userID
inner join deliveryDrivers dd on dd.userID = u.userID
group by wd.dayOfTheWeek
order by count(distinct dd.deliveryDriverID) desc;
go

-- Test View 1: vw_MostDriversByDay
select *
from vw_MostDriversByDay;
go

-- Observation: The first day in alphabetical order will be returned in case of a tie.


--------------------------------------------------------------------------------
-- View 2: vw_ProductsOver35Euros
--
-- Purpose: Return the floristID, productID and the product's sale price of all products that cost more than 35 euros.
--------------------------------------------------------------------------------
create view vw_ProductsOver35Euros as
select
    p.floristID,
    p.productID,
    p.salePrice
from products p
where p.salePrice > 35;
go

-- Test View 2: vw_ProductsOver35Euros
select *
from vw_ProductsOver35Euros;
go

--------------------------------------------------------------------------------
-- View 3: vw_OrdersByDayAndHour
--
-- Purpose: Return the date, and time (in 24-hour format), for instances where more than one order was placed.
--------------------------------------------------------------------------------
create view vw_OrdersByDayAndHour as
select
    cast(o.creationDateTime as date) as OrderDate,
    format(o.creationDateTime, 'HH:mm') + 'h' as OrderHour, -- Time in 24-hour format with the 'h' suffix indicating hours
    count(o.orderID) as TotalOrders
from orders o
group by
    cast(o.creationDateTime as date),
    format(o.creationDateTime, 'HH:mm')
having count(o.orderID) > 1;
go

-- Test View 3: vw_OrdersByDayAndHour
select *
from vw_OrdersByDayAndHour;
go

--------------------------------------------------------------------------------
-- View 4: vw_DeliveryDriverStatusCount
--
-- Purpose: Return the number of delivery drivers for each status
--------------------------------------------------------------------------------
create view vw_DeliveryDriverStatusCount as
select
    dd.status,
    count(dd.deliveryDriverID) as TotalDrivers
from deliveryDrivers dd
group by dd.status;
go

-- Test View 4: vw_DeliveryDriverStatusCount
select *
from vw_DeliveryDriverStatusCount;
go

--------------------------------------------------------------------------------
-- View 5: vw_ThreeRelevantProducts
--
-- Purpose: Return the 3 most relevant products (lowest priority) from the florist with the highest number of products available.
--          Return the product ID, name, remaining stock of those products, and the profit per unit (salePrice - purchasePrice) for them.
--------------------------------------------------------------------------------
create view vw_ThreeRelevantProducts as
select top 3
    p.productID,
    p.name as ProductName,
    p.totalUnitsAvailable as StockLeft,
    (p.salePrice - p.purchasePrice) as ProfitPerUnit
from products p
where p.floristID = (
    select top 1 
        p2.floristID
    from products p2
    group by p2.floristID
    order by count(p2.productID) desc
) and p.priority is not null
order by p.priority asc;
go

-- Test View 5: vw_ThreeRelevantProducts
select *
from vw_ThreeRelevantProducts;
go

--------------------------------------------------------------------------------
-- View 6: vw_NegativeFloristRatings
--
-- Purpose: Return the name, age, and province of customer users who rated any florist negatively, grouped by floristID.
--------------------------------------------------------------------------------
create view vw_NegativeFloristRatings as 
select distinct -- DISTINCT is necessary because a user can have multiple locations (e.g., acting as both florist staff and customer), which might cause duplicate rows in the result.
    fr.floristID,
    CONCAT(u.firstName, ' ', u.lastName) as CustomerName,
    u.age,
    l.province
from floristRatings fr
inner join orders o on fr.orderID = o.orderID
inner join customers c on o.customerID = c.customerID
inner join users u on c.userID = u.userID
inner join userLocation ul on u.userID = ul.userID
inner join locations l on ul.locationID = l.locationID
where fr.rating < 3;
go

-- Test View 6: vw_NegativeFloristRatings
select *
from vw_NegativeFloristRatings
order by floristID asc;
go

--------------------------------------------------------------------------------
-- View 7: vw_OrdersWithIssuesAndRatings
--
-- Purpose: For orders with issues, return how much money customers spent, the florist’s rating, and the delivery driver’s rating. 
--          If either rating is NULL, the order is excluded, as it indicates that the customer has not provided the respective rating yet at the time of the query.
--------------------------------------------------------------------------------
create view vw_OrdersWithIssuesAndRatings as
select
    o.orderID,
    o.customerID,
    o.issueMessage,
    o.totalPrice as MoneySpent,
    fr.rating as FloristRating,
    ddr.rating as DeliveryDriverRating
from orders o
left outer join floristRatings fr on o.orderID = fr.orderID
left outer join deliveryDriverRatings ddr on o.orderID = ddr.orderID
where o.issueMessage is not null and fr.rating is not null and ddr.rating is not null;
go

-- Test View 7: vw_OrdersWithIssuesAndRatings
select *
from vw_OrdersWithIssuesAndRatings
order by MoneySpent desc;
go

--------------------------------------------------------------------------------
-- View 8: vw_FreeEcoCustomers
--
-- Purpose: Return the nickname, phone number, and email of all customers who had free shipping on their orders and used eco-friendly packaging.
--          Group the results by customerID and include the total number of products ordered.
--------------------------------------------------------------------------------

/*
OBSERVATION:
	We create a virtual "table" called EcoData using a subquery. 
	This is necessary because the orderID is used for the join with orderDetails, even though the orderID is not required in the final output.
	The subquery simplifies the logic and allows us to group and filter the data effectively for the final SELECT
*/
create view vw_FreeEcoCustomers as
select
    EcoData.customerID,
    EcoData.nickname,
    EcoData.phoneNumber,
    EcoData.email,
    sum(EcoData.TotalItems) as TotalItemsOrdered
from (
    select
        o.orderID,
        c.customerID,
        u.nickname,
        u.phoneNumber,
        u.email,
        od.productQuantity as TotalItems
    from orders o
    inner join customers c on o.customerID = c.customerID
    inner join users u on c.userID = u.userID
    inner join orderDetails od on o.orderID = od.orderID
    where o.shippingCost = 0 and o.packagingType = 'EcoFriendly'
) as EcoData
group by EcoData.customerID, EcoData.nickname, EcoData.phoneNumber, EcoData.email;
go

-- Test View 8: vw_FreeEcoCustomers
select *
from vw_FreeEcoCustomers
order by TotalItemsOrdered desc;
go

--------------------------------------------------------------------------------
-- View 9: vw_10LeastStock
--
-- Purpose: Return the product name and stock remaining across all florists for the 10 products with the least stock.
--------------------------------------------------------------------------------
create view vw_10LeastStock as
select top 10
    p.name as ProductName,
    sum(p.totalUnitsAvailable) as TotalStock
from products p
group by p.name
order by sum(p.totalUnitsAvailable) asc;
go

-- Test View 9: vw_10LeastStock
select *
from vw_10LeastStock;
go

--------------------------------------------------------------------------------
-- View 10: vw_HighestDiscounts
--
-- Purpose: Return the orderDetailID, the total quantity of products bought, and the total money saved by the customer for orders that received discounts.
--          (A discount is considered as TotalMoneySaved > 0)
--------------------------------------------------------------------------------
create view vw_HighestDiscounts as
select
    od.orderDetailID,
    od.productQuantity as TotalQuantity,
    ((p.salePrice * od.productQuantity) - od.totalProductPrice) as TotalMoneySaved
from orderDetails od
	inner join products p on od.productID = p.productID
where ((p.salePrice * od.productQuantity) - od.totalProductPrice) > 0;
go

-- Test View 10: vw_HighestDiscounts
select *
from vw_HighestDiscounts
order by TotalMoneySaved desc;
go
