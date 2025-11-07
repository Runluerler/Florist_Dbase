USE master;
GO

-- Create the database if it does not exist
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'PetalMi')
BEGIN
    CREATE DATABASE PetalMi;
END
GO

USE PetalMi;
GO

-- Drop tables in the correct order
DROP TABLE IF EXISTS deliveryDriverRatings;
DROP TABLE IF EXISTS floristRatings;
DROP TABLE IF EXISTS employeeWorkingHours;
DROP TABLE IF EXISTS employeeWorkingDays;
DROP TABLE IF EXISTS workingDays;  -- Added: drop the workingDays table
DROP TABLE IF EXISTS orderDetails;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS contracts;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS deliveryDriverVehicles;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS floristCollaborator;
DROP TABLE IF EXISTS floristManager;
DROP TABLE IF EXISTS floristStaff;
DROP TABLE IF EXISTS deliveryDrivers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS userLocation;
DROP TABLE IF EXISTS florists;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS locations;
GO


--------------------------------------------------------------------
-- Table 1: locations
--------------------------------------------------------------------
CREATE TABLE locations (
    locationID INT IDENTITY(1,1),
    street NVARCHAR(64) NOT NULL,
    number INT NOT NULL,
    floor INT,
    apartment NVARCHAR(8),
    postalCode NVARCHAR(8) NOT NULL,
    city NVARCHAR(64) NOT NULL,
    province NVARCHAR(64),
    country NVARCHAR(64) NOT NULL,
    CONSTRAINT PK_Locations PRIMARY KEY (locationID)
);
GO

--------------------------------------------------------------------
-- Table 2: users
--------------------------------------------------------------------
CREATE TABLE users (
    userID INT NOT NULL IDENTITY(1,1),
    firstName NVARCHAR(64) NOT NULL,
    lastName NVARCHAR(64) NOT NULL,
    birthday DATE NOT NULL,
    email NVARCHAR(64) NOT NULL UNIQUE,
    phoneNumber NVARCHAR(64) NOT NULL UNIQUE,
    avatar NVARCHAR(256) NULL DEFAULT 'photos/avatars/default-avatar.png',
    nickname NVARCHAR(64) NOT NULL UNIQUE,
    userRole NVARCHAR(64),
    CONSTRAINT PK_Users PRIMARY KEY (userID),
    CONSTRAINT checkPhoneNumberUser CHECK (phoneNumber LIKE '+%' AND LEN(phoneNumber) BETWEEN 10 AND 15),
    CONSTRAINT checkUserRole CHECK (
        -- The string can contain 'Customer', 'FloristStaff', or 'DeliveryDriver' and be separated by commas.
        userRole LIKE '%Customer%' OR
        userRole LIKE '%FloristStaff%' OR
        userRole LIKE '%DeliveryDriver%' OR
        userRole LIKE '%,%' -- This allows multiple roles, such as 'Customer, DeliveryDriver'.
    )
);
GO

-- The following code calculates the user's age and ensures they are at least 18 years old.

alter table users
add age as DATEDIFF(YEAR, birthday, GETDATE()) - case -- cHecks if the birthday has occurred this year: returns 1 if not, 0 otherwise (if yes).
    when MONTH(birthday) > MONTH(GETDATE()) or (MONTH(birthday) = MONTH(GETDATE()) and DAY(birthday) > DAY(GETDATE())) 
    then 1 
    else 0
end;

alter table users
add constraint checkAge check (
    DATEDIFF(YEAR, birthday, GETDATE()) 
    - case 
        when MONTH(birthday) > MONTH(GETDATE()) 
             or (MONTH(birthday) = MONTH(GETDATE()) and DAY(birthday) > DAY(GETDATE())) 
        then 1 
        else 0 
    end >= 18
);
go


--------------------------------------------------------------------
-- Table 3: userLocation
--------------------------------------------------------------------
CREATE TABLE userLocation (
    userID INT,
    locationID INT,
    CONSTRAINT PK_UserLocation PRIMARY KEY (userID, locationID),
    CONSTRAINT FK_UserLocation_User FOREIGN KEY (userID) REFERENCES users(userID) ON DELETE CASCADE ON UPDATE CASCADE,
    -- If a user is deleted, their associated locations are removed, and if the userID changes, it updates accordingly.
    CONSTRAINT FK_UserLocation_Location FOREIGN KEY (locationID) REFERENCES locations(locationID) ON DELETE CASCADE ON UPDATE CASCADE
    -- If a location is deleted, the associations in this table are removed, and if the locationID changes, it updates accordingly.
);
GO

--------------------------------------------------------------------
-- Table 4: customers
--------------------------------------------------------------------
CREATE TABLE customers (
    customerID INT IDENTITY(1,1),
    userID INT NOT NULL UNIQUE,
    CONSTRAINT PK_Customers PRIMARY KEY (customerID),
    CONSTRAINT FK_Customer_User FOREIGN KEY (userID) REFERENCES users(userID) ON DELETE CASCADE
    -- If a user is deleted, the associated customer record is removed.
);
GO

--------------------------------------------------------------------
-- Table 5: deliveryDrivers
--------------------------------------------------------------------
CREATE TABLE deliveryDrivers (
    deliveryDriverID INT IDENTITY(1,1),
    userID INT NOT NULL UNIQUE,
    status NVARCHAR(64) NOT NULL,
    rating TEXT NULL,
    CONSTRAINT PK_DeliveryDrivers PRIMARY KEY (deliveryDriverID),
    CONSTRAINT checkDeliveryDriverStatus CHECK (status IN ('Available', 'On Delivery', 'Off-duty')),
    CONSTRAINT FK_DeliveryDriver_User FOREIGN KEY (userID) REFERENCES users(userID) ON DELETE CASCADE
    -- If a user is deleted, the associated deliveryDriver record is removed.
);
GO

--------------------------------------------------------------------
-- Table 6: vehicles
--------------------------------------------------------------------
CREATE TABLE vehicles (
    vehicleID INT IDENTITY(1,1),
    vehicleType NVARCHAR(64),
    CONSTRAINT PK_Vehicles PRIMARY KEY (vehicleID),
    CONSTRAINT checkVehicleType CHECK (vehicleType IN ('Bike', 'Motorbike', 'Car', 'Electric_Scooter'))
);
GO

--------------------------------------------------------------------
-- Table 7: deliveryDriverVehicles
--------------------------------------------------------------------
CREATE TABLE deliveryDriverVehicles (
    deliveryDriverID INT, 
    vehicleID INT NULL,  -- The vehicleID can be NULL if the driver has no assigned vehicle; this means that the delivery driver will deliver the order on foot.
    CONSTRAINT FK_DeliveryDriverVehicle_DeliveryDriver FOREIGN KEY (deliveryDriverID) REFERENCES deliveryDrivers(deliveryDriverID) ON DELETE CASCADE,
	-- If a delivery driver is deleted, their vehicle assignments are removed.
    CONSTRAINT FK_DeliveryDriverVehicle_Vehicle FOREIGN KEY (vehicleID) REFERENCES vehicles(vehicleID) ON DELETE SET NULL,
	-- If a vehicle is deleted, its vehicleID in this table is set to NULL.
    CONSTRAINT UNIQUE_DeliveryDriver_Vehicle UNIQUE (deliveryDriverID, vehicleID)  
	-- Prevent the same driver from having the same vehicle more than once. Not possible using PRIMARY KEY because vehicle could be null.
);
GO


--------------------------------------------------------------------
-- Table 8: florists
--------------------------------------------------------------------
CREATE TABLE florists (
    floristID INT NOT NULL,
    name NVARCHAR(64) NOT NULL UNIQUE,
    email NVARCHAR(128) NOT NULL UNIQUE,
    websiteAddress NVARCHAR(256) NOT NULL,
    description NVARCHAR(256) NOT NULL,
    openingHour TIME NOT NULL,
    closingHour TIME NOT NULL,
    postalAddress NVARCHAR(256) DEFAULT NULL,
    phoneNumber NVARCHAR(64) NOT NULL UNIQUE,
    shippingCost FLOAT NOT NULL,
    averageServiceTime FLOAT DEFAULT NULL,
    status NVARCHAR(64),
    rating FLOAT DEFAULT NULL,
    photo NVARCHAR(256) NULL DEFAULT 'photos/florists/default-florist.png',
    CONSTRAINT PK_Florists PRIMARY KEY (floristID),
    CONSTRAINT checkStatus CHECK (status IN ('Open', 'Closed', 'Temporarily Unavailable')),
    CONSTRAINT checkPhoneNumberFlorist CHECK (phoneNumber LIKE '+%' AND LEN(phoneNumber) BETWEEN 10 AND 15)
);
GO

--------------------------------------------------------------------
-- Table 9: floristStaff
--------------------------------------------------------------------
CREATE TABLE floristStaff (
    floristStaffID INT IDENTITY(1,1),
    userID INT NOT NULL UNIQUE,
    floristID INT NOT NULL,
    floristStaffRole NVARCHAR(64),
    CONSTRAINT PK_FloristStaff PRIMARY KEY (floristStaffID),
    CONSTRAINT checkFloristStaffRole CHECK (floristStaffRole IN ('FloristManager', 'FloristCollaborator')),
    CONSTRAINT FK_FloristStaff_User FOREIGN KEY (userID) REFERENCES users(userID) ON DELETE CASCADE,
    -- If a user is deleted, their floristStaff record is removed.
    CONSTRAINT FK_FloristStaff_Florist FOREIGN KEY (floristID) REFERENCES florists(floristID) ON DELETE CASCADE
    -- If a florist is deleted, the associated floristStaff records are removed.
);
GO

--------------------------------------------------------------------
-- Table 10: floristManager
--------------------------------------------------------------------
CREATE TABLE floristManager (
    floristManagerID INT IDENTITY(1,1),
    floristStaffID INT NOT NULL UNIQUE,
    CONSTRAINT PK_FloristManager PRIMARY KEY (floristManagerID),
    CONSTRAINT FK_FloristManager_FloristStaff FOREIGN KEY (floristStaffID) REFERENCES floristStaff(floristStaffID) ON DELETE CASCADE
    -- If a floristStaff is deleted, the associated floristManager record is removed.
);
GO

--------------------------------------------------------------------
-- Table 11: floristCollaborator
--------------------------------------------------------------------
CREATE TABLE floristCollaborator (
    floristCollaboratorID INT IDENTITY(1,1),
    floristStaffID INT NOT NULL UNIQUE,
    floristManagerID INT NOT NULL, -- A FloristManagerID set to 0 indicates a temporary lack of a manager.
    CONSTRAINT PK_FloristCollaborator PRIMARY KEY (floristCollaboratorID),
    CONSTRAINT FK_FloristCollaborator_FloristStaff FOREIGN KEY (floristStaffID) REFERENCES floristStaff(floristStaffID) ON DELETE CASCADE,
    -- If a floristStaff is deleted, their floristCollaborator record is removed.
    CONSTRAINT FK_FloristCollaborator_FloristManager FOREIGN KEY (floristManagerID) REFERENCES floristManager(floristManagerID) ON DELETE NO ACTION
    -- If a floristManager is deleted, their associated floristCollaborators are retained.
);
GO


--------------------------------------------------------------------
-- Table 12: suppliers
--------------------------------------------------------------------

CREATE TABLE suppliers (
    supplierID INT IDENTITY(1,1),
    name NVARCHAR(64) NOT NULL,
    email NVARCHAR(128) NOT NULL UNIQUE,
    phoneNumber NVARCHAR(64) NOT NULL UNIQUE,
    CONSTRAINT PK_Supplier PRIMARY KEY (supplierID),
    CONSTRAINT checkPhoneNumberSupplier CHECK (phoneNumber LIKE '+%' AND LEN(phoneNumber) BETWEEN 10 AND 15)
);
GO


--------------------------------------------------------------------
-- Table 13: contracts
--------------------------------------------------------------------
CREATE TABLE contracts (
    contractID INT NOT NULL,
    floristID INT NOT NULL,
    supplierID INT NOT NULL,
    contractDate DATE NULL, -- If it is null, it will mean that the contract has an indefinite duration.
    CONSTRAINT PK_Contract PRIMARY KEY (contractID),
    CONSTRAINT UQ_FloristSupplier UNIQUE (floristID, supplierID),
    CONSTRAINT FK_Contract_Florist FOREIGN KEY (floristID) REFERENCES florists(floristID) ON DELETE CASCADE,
    -- If a florist is deleted, their associated contracts are automatically removed.
    CONSTRAINT FK_Contract_Supplier FOREIGN KEY (supplierID) REFERENCES suppliers(supplierID) ON DELETE CASCADE
    -- If a supplier is deleted, their associated contracts are automatically removed.
);
GO

-- Create an index on the contractID column
CREATE INDEX IX_Contract_ContractID
ON contracts(contractID);
GO


--------------------------------------------------------------------
-- Table 14: products
--------------------------------------------------------------------
CREATE TABLE products (
    productID INT IDENTITY(1,1),
    name NVARCHAR(64) NOT NULL,
    description NVARCHAR(256) NOT NULL,
    purchasePrice FLOAT NOT NULL,
    salePrice FLOAT NOT NULL,
    totalUnitsAvailable INT,
    soldUnits INT DEFAULT NULL,
    category NVARCHAR(64),
    priority INT DEFAULT NULL,
    photo NVARCHAR(256) NULL DEFAULT 'photos/florists/default-florist.png',
    floristID INT NOT NULL,
	supplierID INT NOT NULL,
    CONSTRAINT PK_Products PRIMARY KEY (productID),
    CONSTRAINT checkCategory CHECK (category IN ('Single_Flower', 'Bouquet', 'Indoor_Plant', 'Outdoor_Plant', 'Wreath', 'Basket', 'Accessory')),
    CONSTRAINT FK_Product_Florist FOREIGN KEY (floristID) REFERENCES florists(floristID) ON DELETE CASCADE,
    -- If a florist is deleted, their associated products are removed.
	CONSTRAINT FK_Product_Supplier FOREIGN KEY (supplierID) REFERENCES suppliers(supplierID) ON DELETE NO ACTION ON UPDATE CASCADE
	-- Prevents deleting a supplier if products reference it and allows updating the supplierID in products when it changes in suppliers.
);
GO


--------------------------------------------------------------------
-- Table 15: orders
--------------------------------------------------------------------
CREATE TABLE orders (
    orderID INT IDENTITY(1,1),
    creationDateTime DATETIME NOT NULL,
    acceptanceDateTime DATETIME DEFAULT NULL,
    shippingDateTime DATETIME DEFAULT NULL,
    shippingCost FLOAT DEFAULT NULL,
    totalPrice FLOAT DEFAULT NULL,
    orderStatus NVARCHAR(64) DEFAULT 'Pending',
    paymentStatus NVARCHAR(64) DEFAULT 'Not Selected',
    packagingType NVARCHAR(64) DEFAULT 'Standard',
    issueMessage NVARCHAR(256) DEFAULT NULL,
    customerID INT NOT NULL,
    floristID INT NOT NULL,
    deliveryDriverID INT DEFAULT NULL,
    CONSTRAINT PK_Orders PRIMARY KEY (orderID),
    CONSTRAINT checkOrderStatus CHECK (orderStatus IN ('Pending', 'InPreparation', 'OutForDelivery', 'Delivered')),
    CONSTRAINT checkPaymentStatus CHECK (paymentStatus IN ('Not Selected', 'Pending', 'Completed')),
    CONSTRAINT checkPackagingType CHECK (packagingType IN ('Standard', 'EcoFriendly')),
    CONSTRAINT FK_Order_Customer FOREIGN KEY (customerID) REFERENCES customers(customerID) ON DELETE NO ACTION,
    -- Prevents deleting a customer with associated orders.
    CONSTRAINT FK_Order_Florist FOREIGN KEY (floristID) REFERENCES florists(floristID) ON DELETE NO ACTION,
    -- Prevents deleting a florist with associated orders.
    CONSTRAINT FK_Order_DeliveryDriver FOREIGN KEY (deliveryDriverID) REFERENCES deliveryDrivers(deliveryDriverID) ON DELETE SET NULL
    -- If a delivery driver is deleted, their ID in associated orders is set to NULL.
);
GO

/*
The deliveryDriverID in the 'orders' table can be NULL because, at the time of order creation, 
a delivery driver may not yet be assigned. This allows orders to be recorded without an immediate driver assignment, 
providing flexibility to assign a driver later in the workflow.
*/

--------------------------------------------------------------------
-- Table 16: orderDetails
--------------------------------------------------------------------
CREATE TABLE orderDetails (
    orderDetailID INT IDENTITY(1,1),
    productQuantity INT,
    totalProductPrice FLOAT DEFAULT NULL,
    orderID INT,
    productID INT,
    CONSTRAINT PK_OrderDetails PRIMARY KEY (orderDetailID),
    CONSTRAINT FK_OrderDetail_Order FOREIGN KEY (orderID) REFERENCES orders(orderID) ON DELETE CASCADE,
    -- If an order is deleted, its associated order details are removed.
    CONSTRAINT FK_OrderDetail_Product FOREIGN KEY (productID) REFERENCES products(productID) ON DELETE NO ACTION
    -- Prevents deleting a product associated with order details to preserve sales history.
);
GO

--------------------------------------------------------------------
-- Table 17: workingDays
--------------------------------------------------------------------
CREATE TABLE workingDays (
    workingDayID INT IDENTITY(1,1),
    floristEntryHour TIME,
    floristExitHour TIME,
    dayOfTheWeek NVARCHAR(32),
    floristID INT,
    CONSTRAINT PK_WorkingDays PRIMARY KEY (workingDayID),
    CONSTRAINT checkDayOfTheWeek CHECK (dayOfTheWeek IN ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')),
    CONSTRAINT FK_WorkingDay_Florist FOREIGN KEY (floristID) REFERENCES florists(floristID) ON DELETE CASCADE
    -- If a florist is deleted, their working days are removed.
);
GO

--------------------------------------------------------------------
-- Table 18: employeeWorkingDays
--------------------------------------------------------------------
CREATE TABLE employeeWorkingDays (
    employeeWorkingDayID INT IDENTITY(1,1),
    employeeEntryHour TIME,
    employeeExitHour TIME,
    hoursWorked INT DEFAULT NULL,
    userID INT NOT NULL,
    workingDayID INT NOT NULL,
    CONSTRAINT PK_EmployeeWorkingDays PRIMARY KEY (employeeWorkingDayID),
    CONSTRAINT checkDailyHours CHECK (hoursWorked BETWEEN 0 AND 8),
    CONSTRAINT FK_EmployeeWorkingDay_User FOREIGN KEY (userID) REFERENCES users(userID) ON DELETE CASCADE,
    -- If a user is deleted, their associated working days are removed.
    CONSTRAINT FK_EmployeeWorkingDay_WorkingDay FOREIGN KEY (workingDayID) REFERENCES workingDays(workingDayID) ON DELETE CASCADE
    -- If a working day is deleted, its associated employee records are removed.
);
GO

--------------------------------------------------------------------
-- Table 19: employeeWorkingHours
--------------------------------------------------------------------
CREATE TABLE employeeWorkingHours (
    employeeWorkingHourID INT IDENTITY(1,1),
    userID INT NOT NULL UNIQUE,
    workingHours NVARCHAR(64) DEFAULT NULL,
    CONSTRAINT PK_EmployeeWorkingHours PRIMARY KEY (employeeWorkingHourID),
    CONSTRAINT FK_EmployeeWorkingHour_UserID FOREIGN KEY (userID) REFERENCES users(userID) ON DELETE CASCADE
    -- If a user is deleted, their working hour record is removed.
);
GO


--------------------------------------------------------------------
-- Table 20: deliveryDriverRatings
--------------------------------------------------------------------
CREATE TABLE deliveryDriverRatings (
    ratingID INT IDENTITY(1,1),
    rating NVARCHAR(64),  -- List of ratings such as Good, Bad, Acceptable
    deliveryDriverID INT NOT NULL,
    orderID INT,
    CONSTRAINT PK_DeliveryDriverRatings PRIMARY KEY (ratingID),
    CONSTRAINT checkRating CHECK (rating IN ('Good', 'Bad', 'Acceptable')),
    CONSTRAINT FK_DeliveryDriverRating_DeliveryDriver FOREIGN KEY (deliveryDriverID) REFERENCES deliveryDrivers(deliveryDriverID) ON DELETE CASCADE,
    -- If a delivery driver is deleted, their ratings are removed.
    CONSTRAINT FK_DeliveryDriverRating_Order FOREIGN KEY (orderID) REFERENCES orders(orderID) ON DELETE SET NULL
    -- If an order is deleted, the corresponding orderID in the rating is set to NULL.
);
GO

--------------------------------------------------------------------
-- Table 21: floristRatings
--------------------------------------------------------------------
CREATE TABLE floristRatings (
    ratingID INT IDENTITY(1,1),
    rating FLOAT DEFAULT NULL,  -- Rating from 1 to 5
    floristID INT NOT NULL,
    orderID INT,
    CONSTRAINT PK_FloristRatings PRIMARY KEY (ratingID),
    CONSTRAINT checkRatingFlorist CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT FK_FloristRating_Florist FOREIGN KEY (floristID) REFERENCES florists(floristID) ON DELETE CASCADE,
    -- If a florist is deleted, their ratings are removed.
    CONSTRAINT FK_FloristRating_Order FOREIGN KEY (orderID) REFERENCES orders(orderID) ON DELETE SET NULL
    -- If an order is deleted, the corresponding orderID in the rating is set to NULL.
);
GO



--------------------------------------------------------------------
-- ROLES
--------------------------------------------------------------------

-- ROLE CREATION
if not exists (select * from sys.database_principals where type = 'R' and name = 'FloristStaff')
begin
    create role FloristStaff;
end
go

if not exists (select * from sys.database_principals where type = 'R' and name = 'Customer')
begin
    create role Customer;
end
go

if not exists (select * from sys.database_principals where type = 'R' and name = 'DeliveryDriver')
begin
    create role DeliveryDriver;
end
go

-- ROLE RESTRICTION  
-- Deny access to the 'purchasePrice' column for the 'public' role (all other roles)  
deny select on products(purchasePrice) to public;  
go  

-- Grant access to the 'purchasePrice' column only to the 'FloristStaff' role  
grant select on products(purchasePrice) to FloristStaff;  
go  


/*
RAISERROR (message_string, severity, state);

1. message_string:
   - This is the error message that will be displayed when RAISERROR is executed. It's the text that describes the error.
   - Example: 'An error has occurred'

2. severity:
   - This number indicates the level of severity of the error. The values range from 0 to 25:
     - 0 to 10: Informational errors (don’t stop execution).
     - 11 to 16: User errors (like incorrect data or formatting).
     - 17 to 19: System errors (issues with the server or resources).
     - 20 to 25: Critical system errors (require session termination).

3. state:
   - This value is a number between 0 and 255 used to identify the state of the error. It doesn’t change the behavior of the error but can be useful to distinguish between different types of errors within the same RAISERROR call.
   - Typically, **1** is used for the error state.


General guideline for error handling:
- For **generic errors**, use **(text, 0, 1)**.
- For **role-based errors**, use **(text, 16, 1)**.
- For **system rule violations**, use **(text, 18, 1)**.
- For **critical errors**, use **(text, 20, 1)**.

Examples:
RAISERROR('Unexpected info.', 0, 1); -- Generic error
RAISERROR('Only employees (FloristStaff or DeliveryDriver) can have records here.', 16, 1); -- Role-based error
RAISERROR('Working hours exceed allowed limits.', 18, 1); -- System rule violation
RAISERROR('Unexpected system failure occurred.', 20, 1); -- Critical error
*/
