use PetalMi;
go

-- -------------------------------------------------------------------------
-- Drop all existing stored procedures to avoid conflicts
-- -------------------------------------------------------------------------

drop procedure if exists sp_UpdateProductSellingPrice;
drop procedure if exists sp_UpdateFloristShippingPrice;
drop procedure if exists sp_DeleteProduct;
drop procedure if exists sp_IncreaseMostPopularProductPrice;
drop procedure if exists sp_AddVehicleToDeliveryDriver;
drop procedure if exists sp_UpdateEmployeeTotalWorkingHours;
drop procedure if exists sp_GetPaidAndPendingOrdersForFlorist;
drop procedure if exists sp_UpdateDriverRatingToMostFrequent;
drop procedure if exists sp_GetFloristFinancials;
go

/*
OBSERVATION: We’ll use this structure to display, simply and easily, on the console what happens according to the test being run:
			 select 'text' as StatusMessage;

*/

-- -------------------------------------------------------------------------
-- Procedure 1: sp_UpdateProductSellingPrice
-- Purpose: Given a productID and a new price, update the product’s selling price.
-- -------------------------------------------------------------------------

create procedure sp_UpdateProductSellingPrice
    @ProductID int,
    @NewSalePrice float
as
begin
    -- Check if the product exists
    if exists (select 1 from products where productID = @ProductID)
    begin
        update products
        set salePrice = @NewSalePrice
        where productID = @ProductID;
        select 'Product sale price updated successfully.' as StatusMessage;
    end
    else
    begin
        select 'Product not found.' as StatusMessage;
    end
end;
go

-- Test Procedure 1: sp_UpdateProductSellingPrice
exec sp_UpdateProductSellingPrice @ProductID = 1, @NewSalePrice = 25.00;
go

-- -------------------------------------------------------------------------
-- Procedure 2: sp_UpdateFloristShippingPrice
-- Purpose: Update the shipping price of a florist with the specified floristID to the given value.
-- -------------------------------------------------------------------------

create procedure sp_UpdateFloristShippingPrice
    @FloristID int,
    @NewShippingCost float
as
begin
    -- Check if the florist exists
    if exists (select 1 from florists where floristID = @FloristID)
    begin
        update florists
        set shippingCost = @NewShippingCost
        where floristID = @FloristID;
        select 'Florist shipping cost updated successfully.' as StatusMessage;
    end
    else
    begin
        select 'Florist not found.' as StatusMessage;
    end
end;
go

-- Test Procedure 2: sp_UpdateFloristShippingPrice
exec sp_UpdateFloristShippingPrice @FloristID = 1, @NewShippingCost = 10.00;
go

-- -------------------------------------------------------------------------
-- Procedure 3: sp_DeleteProduct
-- Purpose: Delete a product with the specified name, either for a specific florist or for all florists.
-- -------------------------------------------------------------------------

create procedure sp_DeleteProduct
    @ProductName nvarchar(64),
    @FloristID int = null
as
begin
    if @FloristID is not null
    begin
        -- Check if the product exists for the specified florist
        if exists (select 1 from products where name = @ProductName and floristID = @FloristID)
        begin

            -- Check if the product is referenced in orderDetails
            if exists (select 1 from orderDetails od inner join products p on od.productID = p.productID
                where p.name = @ProductName and p.floristID = @FloristID
            )
            begin
                select 'Cannot delete product(s) as they are referenced in existing orders.' as StatusMessage;
                return;
            end

            -- Delete the product for the specified florist
            delete from products
            where name = @ProductName and floristID = @FloristID;
            select 'Product(s) deleted successfully for the specified florist.' as StatusMessage;
        end
        else
        begin
            select 'No matching product found for the specified florist.' as StatusMessage;
        end
    end
    else
    begin
        -- Check if the product exists globally
        if exists (select 1 from products where name = @ProductName)
        begin
            -- Check if the product is referenced in orderDetails for all florists
            if exists (select 1 from orderDetails od inner join products p on od.productID = p.productID
                where p.name = @ProductName
            )
            begin
                select 'Cannot delete product(s) as they are referenced in existing orders.' as StatusMessage;
                return;
            end

            -- Delete the product for all florists
            delete from products
            where name = @ProductName;
            select 'Product(s) deleted successfully for all florists.' as StatusMessage;
        end
        else
        begin
            select 'No matching product found.' as StatusMessage;
        end
    end
end;
go

-- Test Procedure 3: sp_DeleteProduct
exec sp_DeleteProduct @ProductName = 'Snake Plant', @FloristID = 1;
go

-- -------------------------------------------------------------------------
-- Procedure 4: sp_IncreaseMostPopularProductPrice
-- Purpose: Increase the price of the most popular product (the one with the most sales) by 15% for a specified florist.
-- -------------------------------------------------------------------------

create procedure sp_IncreaseMostPopularProductPrice
    @FloristID int
as
begin
    -- Find the product with the highest soldUnits for the specified florist
    declare @ProductID int;
    declare @CurrentPrice float;
    declare @NewPrice float;

    select top 1 @ProductID = productID, @CurrentPrice = salePrice
    from products
    where floristID = @FloristID
    order by soldUnits desc;

    if @ProductID is not null
    begin
        set @NewPrice = round(@CurrentPrice * 1.15, 2);
        update products
        set salePrice = @NewPrice
        where productID = @ProductID;
        select 'Most popular product price increased by 15%.' as StatusMessage;
    end
    else
    begin
        select 'No products found for the specified florist.' as StatusMessage;
    end
end;
go

-- Test Procedure 4: sp_IncreaseMostPopularProductPrice
exec sp_IncreaseMostPopularProductPrice @FloristID = 1;
go

-- -------------------------------------------------------------------------
-- Procedure 5: sp_AddVehicleToDeliveryDriver
-- Purpose: Given a deliveryDriverID, add a new vehicle to the driver’s list of available vehicles.
-- -------------------------------------------------------------------------

create procedure sp_AddVehicleToDeliveryDriver
    @DeliveryDriverID int,
    @VehicleID int
as
begin
    -- Check if delivery driver exists
    if not exists (select 1 from deliveryDrivers where deliveryDriverID = @DeliveryDriverID)
    begin
        select 'Delivery driver not found.' as StatusMessage;
        return;
    end

    -- Check if vehicle exists
    if not exists (select 1 from vehicles where vehicleID = @VehicleID)
    begin
        select 'Vehicle not found.' as StatusMessage;
        return;
    end

    -- Check if the driver already has the vehicle
    if exists (select 1 from deliveryDriverVehicles where deliveryDriverID = @DeliveryDriverID and vehicleID = @VehicleID)
    begin
        select 'Delivery driver already has this vehicle.' as StatusMessage;
    end
    else
    begin
        insert into deliveryDriverVehicles (deliveryDriverID, vehicleID)
        values (@DeliveryDriverID, @VehicleID);

        select 'Vehicle added to delivery driver successfully.' as StatusMessage;
    end
end;
go

-- Test Procedure 5: sp_AddVehicleToDeliveryDriver
exec sp_AddVehicleToDeliveryDriver @DeliveryDriverID = 1, @VehicleID = 1;
go


-- -------------------------------------------------------------------------
-- Procedure 6: sp_UpdateEmployeeTotalWorkingHours
-- Purpose: Calculate the total weekly working hours for an employee by summing the values in the 'workingHours' column,
-- a comma-separated string representing the hours worked each day of the week. The column is then updated with the calculated total.
-- -------------------------------------------------------------------------

create procedure sp_UpdateEmployeeTotalWorkingHours
    @EmployeeID int
as
begin
    declare @UserID int;
    declare @WorkingHours nvarchar(64);
    declare @TotalHours int = 0;
    declare @CurrentChar nvarchar(1); -- current character being processed
    declare @CurrentNumber nvarchar(10) = ''; -- current number being accumulated

    -- Check if the EmployeeID is a FloristStaffID
    select @UserID = userID from floristStaff where floristStaffID = @EmployeeID;

    if @UserID is null
    begin
        -- Check if the EmployeeID is a DeliveryDriverID
        select @UserID = userID from deliveryDrivers where deliveryDriverID = @EmployeeID;
    end

    if @UserID is null
    begin
        select 'Employee not found.' as StatusMessage;
        return;
    end

    -- Retrieve the current workingHours string for the employee
    select @WorkingHours = workingHours
    from employeeWorkingHours
    where userID = @UserID;

    if @WorkingHours is null
    begin
        select 'No working hours found for the employee.' as StatusMessage;
        return;
    end

    -- Process the workingHours string character by character
    -- The following loop extracts and sums up numbers separated by commas (e.g.: 0,0,0,0,1,0,1 -> 2)
    declare @Index int = 1;

    while @Index <= len(@WorkingHours)
    begin
        -- Extract the current character
        set @CurrentChar = substring(@WorkingHours, @Index, 1);

        if @CurrentChar = ',' -- If it's a comma, sum the current number to the total
        begin
            set @TotalHours = @TotalHours + cast(@CurrentNumber as int);
            set @CurrentNumber = ''; -- Reset the current number
        end
        else -- If it's not a comma, append the character to the current number
        begin
            set @CurrentNumber = @CurrentNumber + @CurrentChar;
        end
        set @Index = @Index + 1; -- Move to the next character
    end

    -- Add the last number in the string (there's no comma after it)
    set @TotalHours = @TotalHours + cast(@CurrentNumber as int);

    -- Update the total working hours in the database
    update employeeWorkingHours
    set workingHours = cast(@TotalHours as nvarchar(64))
    where userID = @UserID;
    select 'Total weekly working hours calculated and updated successfully.' as StatusMessage;
end;
go

-- Test Procedure 6: sp_UpdateEmployeeTotalWorkingHours
exec sp_UpdateEmployeeTotalWorkingHours @EmployeeID = 1;
go


-- -------------------------------------------------------------------------
-- Procedure 7: sp_GetPaidAndPendingOrdersForFlorist
-- Purpose: Return the orderID, orderStatus, paymentStatus, customerID, and deliveryDriverID of all orders for a specific florist
--          whose payment status is 'Completed' and order status is 'Pending'.
-- -------------------------------------------------------------------------

create procedure sp_GetPaidAndPendingOrdersForFlorist
    @FloristID int
as
begin

    -- Check if the florist exists
    if not exists (select 1 from florists where floristID = @FloristID)
    begin
        select 'Florist not found.' as StatusMessage;
        return;
    end

    -- Select orders with paymentStatus 'Completed' and shippingStatus 'OutForDelivery' for the specified florist
    select
        o.orderID,
        o.orderStatus,
        o.paymentStatus,
        o.customerID,
        o.deliveryDriverID
    from orders o
    where o.floristID = @FloristID and o.paymentStatus = 'Completed' and o.orderStatus = 'OutForDelivery';
end;
go

-- Test Procedure 7: sp_GetPaidAndPendingOrdersForFlorist
exec sp_GetPaidAndPendingOrdersForFlorist @FloristID = 1;
go

-- -------------------------------------------------------------------------
-- Procedure 8: sp_UpdateDriverRatingToMostFrequent
-- Purpose: Update the driver’s rating attribute to the most frequent rating they receive.
-- -------------------------------------------------------------------------

create procedure sp_UpdateDriverRatingToMostFrequent
    @DeliveryDriverID int
as
begin
    declare @MostFrequentRating varchar(64);

    -- Check if delivery driver exists
    if not exists (select 1 from deliveryDrivers where deliveryDriverID = @DeliveryDriverID)
    begin
        select 'Delivery driver not found.' as StatusMessage;
        return;
    end

    -- Find the most frequent rating
    select top 1 @MostFrequentRating = rating
    from deliveryDriverRatings
    where deliveryDriverID = @DeliveryDriverID
    group by rating
    order by count(*) desc;

    if @MostFrequentRating is null
    begin
        select 'No ratings found for this delivery driver.' as StatusMessage;
        return;
    end

    -- Update the delivery driver's rating
    update deliveryDrivers
    set rating = @MostFrequentRating
    where deliveryDriverID = @DeliveryDriverID;
    select 'Delivery driver rating updated to the most frequent rating: ' + @MostFrequentRating as StatusMessage;
end;
go

-- Test Procedure 8: sp_UpdateDriverRatingToMostFrequent
exec sp_UpdateDriverRatingToMostFrequent @DeliveryDriverID = 1;
go

-- -------------------------------------------------------------------------
-- Procedure 9: sp_GetFloristFinancials
-- Purpose: For a specific florist, return their total incomes, total payments, and net cash flows.
-- -------------------------------------------------------------------------

create procedure sp_GetFloristFinancials
    @FloristID int
as
begin
    -- Check if the florist exists
    if not exists (select 1 from florists where floristID = @FloristID)
    begin
        select 'Florist not found.' as StatusMessage;
        return;
    end

    declare @TotalIncomes float;
    declare @TotalPayments float;
    declare @NetCashFlows float;

    -- Calculate total incomes
    select @TotalIncomes = sum(od.totalProductPrice)
    from orderDetails od
		inner join orders o on od.orderID = o.orderID
    where o.floristID = @FloristID and o.paymentStatus = 'Completed';

    -- Calculate total payments
    select @TotalPayments = sum(p.purchasePrice * od.productQuantity)
    from orderDetails od
		inner join orders o on od.orderID = o.orderID
		inner join products p on od.productID = p.productID
    where o.floristID = @FloristID and o.paymentStatus = 'Completed';

    -- Calculate net cash flows
	-- Observation: 'isnull' makes sure we don’t get NULL when there’s no data, replacing it with 0
    set @NetCashFlows = isnull(@TotalIncomes, 0) - isnull(@TotalPayments, 0);

    -- Return the financials
    select
        isnull(@TotalIncomes, 0) as TotalIncomes,
        isnull(@TotalPayments, 0) as TotalPayments,
        @NetCashFlows as NetCashFlows;
end;
go

-- Test Procedure 9: sp_GetFloristFinancials
exec sp_GetFloristFinancials @FloristID = 1;
go

