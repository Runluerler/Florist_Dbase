use PetalMi;
go

-- Drop all existing triggers to avoid conflicts
drop trigger if exists trg_ValidateCustomerRole;
drop trigger if exists trg_ValidateFloristStaffRole;
drop trigger if exists trg_ValidateDeliveryDriverRole;
drop trigger if exists trg_CheckEmployeeWorkingHours;
drop trigger if exists trg_ValidateOrderStatusPayment;
drop trigger if exists trg_CalculateShippingCost;
drop trigger if exists trg_RestrictDuplicateRatings;
drop trigger if exists trg_UpdateProductUnitsAfterOrder;
drop trigger if exists trg_ValidateProductForOrder;
drop trigger if exists trg_ValidateWorkingDayHours;
go



/*
-- Please, before testing the triggers, execute the following INSERT statements:
insert into locations (street, number, floor, apartment, postalCode, city, province, country) values
('Calle Castillo de Alcala de Guadaira', 3, 1, 'A', '41013', 'Sevilla', 'Sevilla', 'España'),
('Calle Castillo de Alcala de Guadaira', 3, 2, 'B', '41013', 'Sevilla', 'Sevilla', 'España'),
('Calle Castillo de Alcala de Guadaira', 3, 3, 'C', '41013', 'Sevilla', 'Sevilla', 'España');
go

insert into users (firstName, lastName, birthday, email, phoneNumber, avatar, nickname, userRole) values
('Pepe', 'Gonzalez', cast('2001-01-01' as date), 'pepe.gonzalez@gmail.com', '+34679605321', 'photos/avatars/default-avatar.png', 'PepeG', 'Customer'),
('Curro', 'Lorente', cast('2002-02-02' as date), 'carlos.garcia@gmail.com', '+34679605322', 'photos/avatars/default-avatar.png', 'CurroL', 'FloristStaff'),
('Lola', 'Jiménez', cast('2003-03-03' as date), 'miguel.fernandez@gmail.com', '+34679605323', 'photos/avatars/default-avatar.png', 'LolaJ', 'DeliveryDriver');
go

insert into userLocation (userID, locationID) values
(38, 41),
(39, 42),
(40, 43);
go
*/



/*
    Trigger 1A: trg_ValidateCustomerRole
    Table: customers
    Type: AFTER INSERT
    Purpose:
      - Ensures that only users with the "Customer" role can be added to the "customers" table.
      - If a mismatch is found (e.g., a user with a role other than "Customer"), it raises an error and rolls back the transaction.
*/

create trigger trg_ValidateCustomerRole
on customers
after insert
as
begin
    if exists (
        select 1
        from customers c
        inner join users u on c.userID = u.userID
        where c.customerID in (select customerID from inserted) and u.userRole != 'Customer'
    ) 
	begin
        raiserror('Invalid role: Only users with role "Customer" can be in the Customers table.', 16, 1);
        rollback transaction;
    end;
end;
go

/*
-- TRIGGER TEST: trg_ValidateCustomerRole
-- POSITIVE (+) OR VALID:
insert into customers (userID)
values (38);
go

-- NEGATIVE (-) OR INVALID:
insert into customers (userID)
values (39);
go

insert into customers (userID)
values (40);
go
*/



/*
    Trigger 1B: trg_ValidateFloristStaffRole
    Table: floristStaff
    Type: AFTER INSERT
    Purpose:
      - Ensures that only users with the "FloristStaff" role can be added to the "floristStaff" table.
      - If a mismatch is found (e.g., a user with a role other than "FloristStaff"), it raises an error and rolls back the transaction.
*/

create trigger trg_ValidateFloristStaffRole
on floristStaff
after insert
as
begin
    if exists (
        select 1
        from floristStaff fs
        inner join users u on fs.userID = u.userID
        where fs.floristStaffID in (select floristStaffID from inserted) and u.userRole != 'FloristStaff'
    )
    begin
        raiserror('Invalid role: Only users with role "FloristStaff" can be in the FloristStaff table.', 16, 1);
        rollback transaction;
    end;
end;
go

/*
-- TRIGGER TEST: trg_ValidateFloristStaffRole
-- POSITIVE (+) OR VALID:
insert into floristStaff (userID, floristID, floristStaffRole)
values (39, 1, 'FloristCollaborator');
go

-- NEGATIVE (-) OR INVALID:
insert into floristStaff (userID, floristID, floristStaffRole)
values (38, 1, 'FloristCollaborator');
go

insert into floristStaff (userID, floristID, floristStaffRole)
values (40, 1, 'FloristCollaborator');
go
*/



/*
    Trigger 1C: trg_ValidateDeliveryDriverRole
    Table: deliveryDrivers
    Type: AFTER INSERT
    Purpose:
      - Ensures that only users with the "DeliveryDriver" role can be added to the "deliveryDrivers" table.
      - If a mismatch is found (e.g., a user with a role other than "DeliveryDriver"), it raises an error and rolls back the transaction.
*/

create trigger trg_ValidateDeliveryDriverRole
on deliveryDrivers
after insert
as
begin
    if exists (
        select 1
        from deliveryDrivers dd
        inner join users u on dd.userID = u.userID
        where dd.deliveryDriverID in (select deliveryDriverID from inserted) and u.userRole != 'DeliveryDriver'
    )
    begin
        raiserror('Invalid role: Only users with role "DeliveryDriver" can be in the DeliveryDrivers table.', 16, 1);
        rollback transaction;
    end;
end;
go

/*
-- TRIGGER TEST: trg_ValidateDeliveryDriverRole
-- POSITIVE (+) OR VALID:
insert into deliveryDrivers (userID, status, rating)
values (40, 'Available', null); 
go

-- NEGATIVE (-) OR INVALID:
insert into deliveryDrivers (userID, status, rating)
values (38, 'Available', null);
go

insert into deliveryDrivers (userID, status, rating)
values (39, 'Available', null);
go
*/



/*
    Trigger 2: trg_CheckEmployeeWorkingHours
    Table: employeeWorkingDays
    Type: AFTER INSERT, UPDATE
    Purpose:
      - Ensures employee working hours meet the following conditions:
        1) Entry and exit hours must be within the florist's opening and closing hours.
        2) Daily working hours cannot exceed 8 hours.
        3) Weekly working hours for the employee cannot exceed 40 hours.
      - If any validation fails, the transaction is rolled back, and an error is raised.
      - If all validations pass, the operation is logged.
*/

create trigger trg_CheckEmployeeWorkingHours
on employeeWorkingDays
after insert, update
as
begin
    declare @userID int, @workingDayID int, @hoursWorked int;

    ---------------------------------------------------------------------
    -- 1) Validate that working hours are within florist's opening hours
    ---------------------------------------------------------------------
    if exists (
        select 1
        from inserted i
        inner join workingDays wd on i.workingDayID = wd.workingDayID
        inner join florists f on wd.floristID = f.floristID
        where i.employeeEntryHour < f.openingHour or i.employeeExitHour > f.closingHour
    )
    begin
        raiserror('Employee working hours must be within the florist opening and closing hours.', 16, 1);
        rollback transaction;
        return;
    end;

    ---------------------------------------------------------------------
    -- 2) Validate daily working hours (cannot exceed 8 hours)
    ---------------------------------------------------------------------
    if exists (
        select 1
        from inserted
        where datediff(hour, employeeEntryHour, employeeExitHour) > 8
    )
    begin
        raiserror('Daily working hours cannot exceed 8 hours.', 16, 1);
        rollback transaction;
        return;
    end;

    ---------------------------------------------------------------------
    -- 3) Validate weekly working hours (cannot exceed 40 hours)
    ---------------------------------------------------------------------
    if exists (
        select 1
        from employeeWorkingDays ewd
        inner join inserted i on ewd.userID = i.userID
        where (
            select sum(datediff(hour, e.employeeEntryHour, e.employeeExitHour))
            from employeeWorkingDays e
            where e.userID = i.userID
        ) > 40
    )
    begin
        raiserror('Weekly working hours cannot exceed 40 hours.', 16, 1);
        rollback transaction;
        return;
    end;
end;
go

/*
-- TRIGGER TEST: trg_CheckEmployeeWorkingHours
-- POSITIVE (+) OR VALID:
insert into employeeWorkingDays (employeeEntryHour, employeeExitHour, hoursWorked, userID, workingDayID)
values ('10:00', '15:00', null, 1, 1);
go

-- NEGATIVE (-) OR INVALID:
insert into employeeWorkingDays (employeeEntryHour, employeeExitHour, hoursWorked, userID, workingDayID)
values ('07:00', '15:00', null, 1, 1);
go

insert into employeeWorkingDays (employeeEntryHour, employeeExitHour, hoursWorked, userID, workingDayID)
values ('09:00', '20:00', null, 1, 1);
go
*/



/*
    Trigger 3: trg_ValidateOrderStatusPayment
    Table: orders
    Type: AFTER INSERT, UPDATE
    Purpose:
      - Enforce consistency between 'orderStatus' and payment/datetime fields:
         * 'Pending' => no acceptanceDateTime or shippingDateTime, payment must be 'Not Selected' or 'Pending'.
         * 'InPreparation' => must have acceptanceDateTime, paymentStatus = 'Completed'.
         * 'OutForDelivery'/'Delivered' => must have acceptanceDateTime, shippingDateTime, paymentStatus = 'Completed'.
      - If a mismatch is found, raise an error and roll back.
*/

create trigger trg_ValidateOrderStatusPayment
on orders
after insert, update
as
begin
    --------------------------------------------------------
    -- 1) Pending orders cannot have acceptance/shipping times or invalid payment
    --------------------------------------------------------
    if exists (
        select 1
        from inserted i
        where orderStatus = 'Pending'
          and (
            acceptanceDateTime is not null 
            or shippingDateTime is not null
            or paymentStatus not in ('Not Selected', 'Pending')
          )
    )
    begin
        raiserror('Pending orders can only have creationDateTime and paymentStatus as Not Selected or Pending.', 16, 1);
        rollback transaction;
    end;

    --------------------------------------------------------
    -- 2) InPreparation orders must have acceptance time and payment completed
    --------------------------------------------------------
    if exists (
        select 1
        from inserted
        where orderStatus = 'InPreparation'
          and (
            acceptanceDateTime is null 
            or paymentStatus != 'Completed'
          )
    )
    begin
        raiserror('InPreparation orders must have acceptanceDateTime and paymentStatus as Completed.', 16, 1);
        rollback transaction;
    end;

    --------------------------------------------------------
    -- 3) OutForDelivery / Delivered must have acceptance/shipping times and payment completed
    --------------------------------------------------------
    if exists (
        select 1
        from inserted
        where orderStatus in ('OutForDelivery', 'Delivered')
          and (
            acceptanceDateTime is null
            or shippingDateTime is null
            or paymentStatus != 'Completed'
          )
    )
    begin
        raiserror('OutForDelivery and Delivered orders must have acceptanceDateTime, shippingDateTime and paymentStatus as Completed.', 16, 1);
        rollback transaction;
    end;
end;
go

/*
-- TRIGGER TEST: trg_ValidateOrderStatusPayment
-- POSITIVE (+) OR VALID:
-- Insert a pending order with paymentStatus 'Not Selected'.
insert into orders (creationDateTime, paymentStatus, orderStatus, customerID, floristID)
values (getdate(), 'Not Selected', 'Pending', 1, 1);
go

-- Insert a pending order with paymentStatus 'Pending'.
insert into orders (creationDateTime, paymentStatus, orderStatus, customerID, floristID)
values (getdate(), 'Pending', 'Pending', 2, 2);
go

-- NEGATIVE (-) OR INVALID:
-- Insert a pending order with paymentStatus 'Completed' (Invalid combination).
insert into orders (creationDateTime, paymentStatus, orderStatus, customerID, floristID)
values (getdate(), 'Completed', 'Pending', 1, 1);
go

-- Insert an order with orderStatus different from 'Pending' but paymentStatus 'Pending' (Invalid combination).
insert into orders (creationDateTime, paymentStatus, orderStatus, customerID, floristID)
values (getdate(), 'Pending', 'OutForDelivery', 2, 2);
go
*/



/*
    Trigger 4: trg_CalculateShippingCost
    Table: orders
    Type: AFTER INSERT
    Purpose:
      - If an inserted order has null shippingCost, it automatically assigns the default shipping cost from the florist table.
*/

create trigger trg_CalculateShippingCost
on orders
after insert
as
begin
    update orders
    set shippingCost = (
        select f.shippingCost
        from florists f
        where f.floristID = orders.floristID
    )
    where orderID in (select orderID from inserted) and shippingCost is null;
end;
go

/*
-- TRIGGER TEST: trg_CalculateShippingCost
-- POSITIVE (+) OR VALID:
insert into orders (creationDateTime, customerID, floristID, shippingCost)
values (getdate(), 1, 1, null);
*/



/*
    Trigger 5: trg_RestrictDuplicateRatings
    Table: floristRatings
    Type: AFTER INSERT
    Purpose:
      - Prevents inserting multiple ratings for the same order from the same source.
      - If it detects an existing rating for that order, it raises an error.
*/

create trigger trg_RestrictDuplicateRatings
on floristRatings
after insert
as
begin
    if exists (
        select 1
        from floristRatings fr
        inner join inserted i on fr.orderID = i.orderID
    )
    begin
        raiserror('Duplicate ratings for the same order are not allowed.', 16, 1);
        rollback transaction;
    end
end;
go

/*
-- TRIGGER TEST: trg_RestrictDuplicateRatings
-- NEGATIVE (-) OR INVALID:
-- Attempt to insert a duplicate rating for an already evaluated order.
insert into floristRatings (rating, floristID, orderID)
values (4.5, 1, 1);
go
*/



/*
    Trigger 6: trg_UpdateProductUnitsAfterOrder
    Table: orderDetails
    Type: AFTER INSERT
    Purpose:
      - Updates the 'soldUnits' and 'totalUnitsAvailable' in the 'products' table when new rows are added to the 'orderDetails' table.
*/

create trigger trg_UpdateProductUnitsAfterOrder
on orderDetails
after insert
as
begin

    --------------------------------------------------------------------
    -- 1) Increase the 'soldUnits' in 'products' by the quantity ordered
    --------------------------------------------------------------------
    update p
    set p.soldUnits = isnull(p.soldUnits, 0) + i.productQuantity
    from products p
    inner join inserted i on p.productID = i.productID;

    --------------------------------------------------------------------
    -- 2) Decrease 'totalUnitsAvailable' in 'products' by the quantity ordered
    --------------------------------------------------------------------
    update p
    set p.totalUnitsAvailable = p.totalUnitsAvailable - i.productQuantity
    from products p
    inner join inserted i on p.productID = i.productID;

    -- Validation: Ensure totalUnitsAvailable does not fall below zero
    if exists (
        select 1
        from products
        where totalUnitsAvailable < 0
    )
    begin
        raiserror('The available stock for one or more products cannot be negative.', 16, 1);
        rollback transaction;
        return;
    end;
end;
go

/*
-- TRIGGER TEST: trg_UpdateProductUnitsAfterOrder
-- POSITIVE (+) OR VALID:
-- Insert order details and check product units update.
insert into orderDetails (productQuantity, orderID, productID)
values (3, 1, 1);
go

-- NEGATIVE (-) OR INVALID:
-- Attempt to insert order details causing negative stock.
insert into orderDetails (productQuantity, orderID, productID)
values (1000, 1, 1);
go
*/




/*
    Trigger 7: trg_ValidateProductForOrder
    Table: orderDetails
    Type: AFTER INSERT, UPDATE
    Purpose:
      - Ensures that the product being added to an order belongs to the same florist associated with the order.
      - Validates the following:
        1) The florist associated with the order matches the florist associated with the product.
        2) If the validation fails, the transaction is rolled back and an error is raised.
*/

create trigger trg_ValidateProductForOrder
on orderDetails
after insert, update
as
begin
    begin transaction;

    declare @orderID int;
    declare @productID int;
    declare @floristID int;
    declare @productFloristID int;

    select  @orderID = i.orderID, @productID = i.productID
    from inserted i;

    select  @floristID = floristID 
    from orders 
    where orderID = @orderID;

    -- Validate that the product belongs to the florist
    select  @productFloristID = floristID 
    from products 
    where productID = @productID;

    -- If the florist does not match, rollback the transaction
    if @productFloristID is null or @productFloristID != @floristID
    begin
        rollback transaction;
        raiserror('The product does not belong to the florist associated with this order.', 16, 1);
        return;
    end;

    commit transaction;

end;
go

/*
-- TRIGGER TEST: trg_ValidateProductForOrder
-- POSITIVE (+) OR VALID:
insert into orderDetails (productQuantity, totalProductPrice, orderID, productID)
values (1, null, 49, 57);
go

-- NEGATIVE (-) OR INVALID:
insert into orderDetails (productQuantity, totalProductPrice, orderID, productID)
values (1, null, 49, 17);
go
*/


/*
    Trigger 8: trg_ValidateWorkingDayHours
    Table: workingDays
    Type: AFTER INSERT, UPDATE
    Purpose:
      - Ensures that the florist's entry and exit hours on working days are within the florist's opening and closing hours.
      - Validates the following:
        1) Entry and exit hours are within opening and closing hours.
        2) Rolls back the transaction if validation fails and raises an error.
*/

create trigger trg_ValidateWorkingDayHours
on workingDays
after insert, update
as
begin
    declare @floristOpeningHour time, @floristClosingHour time, @workingDayID int;

    select @workingDayID = workingDayID
    from inserted;

    -- Validate that workingDayID exists
    if @workingDayID is null
    begin
        raiserror('workingDayID is missing in the inserted or updated record.', 16, 1);
        rollback transaction;
        return;
    end;

    -- Retrieve florist's opening and closing hours
    select @floristOpeningHour = f.openingHour, @floristClosingHour = f.closingHour
    from florists f
    join workingDays wd on wd.floristID = f.floristID
    where wd.workingDayID = @workingDayID;

    -- Validate entry and exit hours
    if exists (
        select 1
        from inserted
        where floristEntryHour < @floristOpeningHour or floristExitHour > @floristClosingHour
    )
    begin
        raiserror('Entry and exit hours are not within the florist opening and closing hours.', 16, 1);
        rollback transaction;
    end;
end;
go

/*
-- TRIGGER TEST: trg_ValidateWorkingDayHours
-- POSITIVE (+) OR VALID:
insert into workingDays (floristEntryHour, floristExitHour, dayOfTheWeek, floristID)
values ('09:00', '18:00', 'Monday', 1);
go

-- NEGATIVE (-) OR INVALID:
insert into workingDays (floristEntryHour, floristExitHour, dayOfTheWeek, floristID)
values ('07:00', '18:00', 'Monday', 1);
go
*/

