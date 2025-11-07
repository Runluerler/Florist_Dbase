USE PetalMi;
GO


/*
************************************
***** TABLE POPULATION *****
************************************
*/

--------------------------------------------------------------------
-- 1. Locations (40)
--------------------------------------------------------------------

INSERT INTO locations (street, number, floor, apartment, postalCode, city, province, country) VALUES
('C. Bami', 6, NULL, NULL, '41013', 'Sevilla', 'Sevilla', 'España'), -- LocationID 1: "Floristeria Lola Munoz"
('Av. de la Constitución', 12, 3, 'B', '41001', 'Sevilla', 'Sevilla', 'España'), -- LocationID 2: "Floristeria Lola Munoz 2"
('C. Sierpes', 30, NULL, NULL, '41005', 'Sevilla', 'Sevilla', 'España'), -- LocationID 3: "Floristeria Lola Munoz 3"
('C. Nueva', 100, NULL, NULL, '41050', 'Sevilla', 'Sevilla', 'España'), -- LocationID 4:  "Floristeria Lola Munoz 4" (Under Construction)
('Calle Mayor', 10, NULL, NULL, '41004', 'Sevilla', 'Sevilla', 'España'), -- This and the following locations belong to users.
('Calle San Juan', 20, 2, 'A', '29004', 'Málaga', 'Málaga', 'España'),
('Calle de la Paz', 15, NULL, NULL, '14005', 'Córdoba', 'Córdoba', 'España'),
('Avenida de la Constitución', 50, NULL, NULL, '18002', 'Granada', 'Granada', 'España'),
('Calle Sevilla', 22, NULL, NULL, '41006', 'Sevilla', 'Sevilla', 'España'),
('Calle de las Flores', 18, NULL, NULL, '41007', 'Sevilla', 'Sevilla', 'España'),
('Callejón del Agua', 8, NULL, NULL, '41008', 'Sevilla', 'Sevilla', 'España'),
('Avenida de Andalucía', 35, NULL, NULL, '41009', 'Sevilla', 'Sevilla', 'España'),
('Calle Real', 5, NULL, NULL, '41010', 'Sevilla', 'Sevilla', 'España'),
('Calle Virgen de los Reyes', 45, NULL, NULL, '41011', 'Sevilla', 'Sevilla', 'España'),
('Calle Almendralejo', 60, NULL, NULL, '41012', 'Sevilla', 'Sevilla', 'España'),
('Calle Feria', 25, NULL, NULL, '41013', 'Sevilla', 'Sevilla', 'España'),
('Calle Larga', 30, NULL, NULL, '41014', 'Sevilla', 'Sevilla', 'España'),
('Avenida de las Cortes', 40, NULL, NULL, '41015', 'Sevilla', 'Sevilla', 'España'),
('Calle Constitución', 50, NULL, NULL, '41016', 'Sevilla', 'Sevilla', 'España'),
('Calle María Luisa', 12, NULL, NULL, '41017', 'Sevilla', 'Sevilla', 'España'),
('Calle San Francisco', 8, NULL, NULL, '41018', 'Sevilla', 'Sevilla', 'España'),
('Calle Carlos de Amberes', 14, NULL, NULL, '41019', 'Sevilla', 'Sevilla', 'España'),
('Calle Juan de Garay', 7, NULL, NULL, '41020', 'Sevilla', 'Sevilla', 'España'),
('Avenida de la Puerta de Jerez', 33, NULL, NULL, '41021', 'Sevilla', 'Sevilla', 'España'),
('Calle Antonio Machado', 19, NULL, NULL, '41022', 'Sevilla', 'Sevilla', 'España'),
('Calle Isabel la Católica', 11, NULL, NULL, '41023', 'Sevilla', 'Sevilla', 'España'),
('Calle Marcelo de Villalobos', 27, NULL, NULL, '41024', 'Sevilla', 'Sevilla', 'España'),
('Calle Calzada', 16, NULL, NULL, '41025', 'Sevilla', 'Sevilla', 'España'),
('Avenida Alcalde', 22, NULL, NULL, '41026', 'Sevilla', 'Sevilla', 'España'),
('Calle José Laguillo', 5, NULL, NULL, '41027', 'Sevilla', 'Sevilla', 'España'),
('Calle Los Olivos', 18, NULL, NULL, '41028', 'Sevilla', 'Sevilla', 'España'),
('Calle de la Rosa', 20, NULL, NULL, '41029', 'Sevilla', 'Sevilla', 'España'),
('Calle San Jerónimo', 10, NULL, NULL, '41030', 'Sevilla', 'Sevilla', 'España'),
('Calle Luis de Góngora', 15, NULL, NULL, '41031', 'Sevilla', 'Sevilla', 'España'),
('Calle Alonso Fernández', 9, NULL, NULL, '41032', 'Sevilla', 'Sevilla', 'España'),
('Calle San Jerónimo', 11, NULL, NULL, '41030', 'Sevilla', 'Sevilla', 'España'),
('Calle Luis de Góngora', 14, NULL, NULL, '41031', 'Sevilla', 'Sevilla', 'España'),
('Calle Alonso Fernández', 6, NULL, NULL, '41032', 'Sevilla', 'Sevilla', 'España'),
('Calle Castillo de Constantina', 3, 2, 'A', '41013', 'Sevilla', 'Sevilla', 'España'),
('Calle Castillo de Constantina', 3, 1, 'B', '41013', 'Sevilla', 'Sevilla', 'España');
GO

--------------------------------------------------------------------
-- 2. Users (37)
--------------------------------------------------------------------

INSERT INTO users (firstName, lastName, birthday, email, phoneNumber, avatar, nickname, userRole) VALUES
('Lola', 'Munoz', CAST('1980-04-18' AS DATE), 'lola.munoz@lolamunoz.com', '+34600111201', 'photos/avatars/avatar02.png', 'LolaM', 'FloristStaff'),
('Carlos', 'García', CAST('1983-05-12' AS DATE), 'carlos.garcia@lolamunoz.com', '+34600111203', 'photos/avatars/avatar01.png', 'CarlosG', 'FloristStaff'),
('Miguel', 'Fernandez', CAST('1981-03-10' AS DATE), 'miguel.fernandez@lolamunoz.com', '+34600111205', 'photos/avatars/avatar03.png', 'MiguelF', 'FloristStaff'),
('Juan', 'Martinez', CAST('1975-02-09' AS DATE),  'juan.martinez@lolamunoz.com', '+34600111207', 'photos/avatars/avatar05.png', 'JuanM', 'FloristStaff'),
('Luis', 'Sanchez', CAST('1977-01-04' AS DATE), 'luis.sanchez@lolamunoz.com', '+34600111209', 'photos/avatars/avatar07.png', 'LuisS', 'FloristStaff, Customer'),
('Ana', 'Garcia', CAST('1985-05-24' AS DATE), 'ana.garcia@lolamunoz.com', '+34600111202', 'photos/avatars/avatar04.png', 'AnaG', 'FloristStaff'),
('Lucia', 'Rodriguez', CAST('1986-07-19' AS DATE), 'lucia.rodriguez@lolamunoz.com', '+34600111204', 'photos/avatars/avatar06.png', 'LuciaR', 'FloristStaff'),
('Maria', 'Lopez', CAST('1981-06-23' AS DATE), 'maria.lopez@lolamunoz.com', '+34600111206', 'photos/avatars/avatar08.png', 'MariaL', 'FloristStaff'),
('Sofia', 'Fernandez', CAST('1979-09-15' AS DATE), 'sofia.fernandez@lolamunoz.com', '+34600111208', 'photos/avatars/avatar10.png', 'SofiaF', 'FloristStaff'),
('Adil', 'Khemlani', CAST('1980-08-13' AS DATE), 'adil.khemlani@lolamunoz.com', '+34600111210', 'photos/avatars/avatar09.png', 'AdilK', 'FloristStaff, DeliveryDriver'),
('Pedro', 'Gomez', CAST('1990-10-07' AS DATE), 'pedro.gomez@lolamunoz.com', '+34600111211', 'photos/avatars/default-avatar.png', 'PedroG', 'Customer'),
('Elena', 'Ruiz', CAST('1995-09-02' AS DATE),  'elena.ruiz@lolamunoz.com', '+34600111212', 'photos/avatars/default-avatar.png', 'ElenaR', 'Customer'),
('Jose', 'Diaz', CAST('1994-11-01' AS DATE), 'jose.diaz@gmail.com', '+34600111213', 'photos/avatars/default-avatar.png', 'JoseD', 'Customer'),
('Claudia', 'Sanchez', CAST('1993-12-31' AS DATE), 'claudia.sanchez@gmail.com', '+34600111214', 'photos/avatars/default-avatar.png', 'ClaudiaS', 'Customer'),
('Manuel', 'Gonzalez', CAST('1992-05-30' AS DATE), 'manuel.gonzalez@gmail.com', '+34600111215', 'photos/avatars/default-avatar.png', 'ManuelG', 'Customer'),
('Patricia', 'Martinez', CAST('1996-02-27' AS DATE), 'patricia.martinez@gmail.com', '+34600111216', 'photos/avatars/default-avatar.png', 'PatriciaM', 'Customer'),
('Gabriel', 'Lopez', CAST('1997-02-08' AS DATE), 'gabriel.lopez@gmail.com', '+34600111217', 'photos/avatars/default-avatar.png', 'GabrielL', 'Customer'),
('Sara', 'Fernandez', CAST('1991-02-03' AS DATE), 'sara.fernandez@gmail.com', '+34600111218', 'photos/avatars/default-avatar.png', 'SaraF', 'Customer'),
('Adriana', 'Garcia', CAST('1998-03-26' AS DATE), 'adriana.garcia@gmail.com', '+34600111219', 'photos/avatars/default-avatar.png', 'AdrianaG', 'Customer'),
('Daniel', 'Rodriguez', CAST('2000-01-25' AS DATE), 'daniel.rodriguez@gmail.com', '+34600111220', 'photos/avatars/default-avatar.png', 'DanielR', 'Customer, DeliveryDriver'),
('Raul', 'Gomez', CAST('2001-05-12' AS DATE), 'raul.gomez@gmail.com', '+34600111221', 'photos/avatars/default-avatar.png', 'RaulG', 'Customer'),
('Veronica', 'Lopez', CAST('2003-04-11' AS DATE), 'veronica.lopez@gmail.com', '+34600111222', 'photos/avatars/default-avatar.png', 'VeronicaL', 'Customer'),
('Sergio', 'Diaz', CAST('1997-06-10' AS DATE), 'sergio.diaz@gmail.com', '+34600111223', 'photos/avatars/default-avatar.png', 'SergioD', 'Customer'),
('Natalia', 'Ruiz', CAST('1999-09-06' AS DATE), 'natalia.ruiz@gmail.com', '+34600111224', 'photos/avatars/default-avatar.png', 'NataliaR', 'Customer'),
('Luis', 'Fernandez', CAST('2002-10-28' AS DATE), 'luis.fernandez@gmail.com', '+34600111225', 'photos/avatars/default-avatar.png', 'LuisF', 'Customer'),
('Jorge', 'Martinez', CAST('1990-11-29' AS DATE), 'jorge.martinez@gmail.com', '+34600111226', 'photos/avatars/default-avatar.png', 'JorgeM', 'Customer'),
('Marta', 'Gonzalez', CAST('1993-12-03' AS DATE), 'marta.gonzalez@gmail.com', '+34600111227', 'photos/avatars/default-avatar.png', 'MartaG', 'Customer'),
('Diego', 'Sanchez', CAST('2004-12-14' AS DATE), 'diego.sanchez@gmail.com', '+34600111228', 'photos/avatars/default-avatar.png', 'DiegoS', 'Customer'),
('Rosa', 'Rodriguez', CAST('2005-11-17' AS DATE), 'rosa.rodriguez@gmail.com', '+34600111229', 'photos/avatars/default-avatar.png', 'RosaR', 'Customer'),
('Natalia', 'Lopez', CAST('2003-10-09' AS DATE), 'natalia.lopez@gmail.com', '+34600111230', 'photos/avatars/default-avatar.png', 'NataliaL', 'Customer'),
('Ana', 'Diaz', CAST('2000-08-08' AS DATE), 'ana.diaz@gmail.com', '+34600111231', 'photos/avatars/default-avatar.png', 'AnaD', 'Customer'),
('Pedro', 'Fernandez', CAST('1999-03-03' AS DATE), 'pedro.fernandez@gmail.com', '+34600111232', 'photos/avatars/default-avatar.png', 'PedroF', 'Customer'),
('Lucia', 'Martinez', CAST('1995-02-02' AS DATE), 'lucia.martinez@gmail.com', '+34600111233', 'photos/avatars/default-avatar.png', 'LuciaM', 'Customer'),
('Francisco', 'Gomez', CAST('1992-04-04' AS DATE), 'francisco.gomez@gmail.com', '+34600111234', 'photos/avatars/default-avatar.png', 'FranciscoG', 'Customer'),
('Isabel', 'Lopez', CAST('1998-05-05' AS DATE), 'isabel.lopez@gmail.com', '+34600111235', 'photos/avatars/default-avatar.png', 'IsabelL', 'Customer'),
('Ramon', 'Rodriguez', CAST('2001-06-20' AS DATE), 'ramon.rodriguez@gmail.com', '+34600111236', 'photos/avatars/default-avatar.png', 'RamonR', 'Customer'),
('Hugo', 'Mira', CAST('2003-01-22' AS DATE), 'hugo.mira@gmail.com', '+34600111237', 'photos/avatars/default-avatar.png', 'HugoM', 'Customer');
GO

--------------------------------------------------------------------
-- 3. UserLocations
-- OBSERVATION: Each user has at least one location, and 4 users have multiple roles represented by multiple locations.
--------------------------------------------------------------------

INSERT INTO userLocation (userID, locationID) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 36),  -- User 5 is both a FloristCollaborator and a Customer
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 37), -- User 10 is both a FloristCollaborator and a DeliveryDriver
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 38),  -- User 15 is both a FloristCollaborator and a DeliveryDriver
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 39),  -- User 20 is both a DeliveryDriver and a Customer
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25),
(26, 26),
(27, 27),
(28, 28),
(29, 29),
(30, 30),
(31, 31),
(32, 32),
(33, 33),
(34, 34),
(35, 35),
(36, 36);
GO

--------------------------------------------------------------------
-- 4. Florists (4)
--------------------------------------------------------------------

INSERT INTO florists (floristID, name, email, websiteAddress, description, openingHour, closingHour, postalAddress, phoneNumber, shippingCost, averageServiceTime, status, rating, photo) VALUES
(1, 'Floristeria Lola Munoz', 'contact@floristlolamunoz.com', 'https://lolamunoz.es/', 'A premier florist under the Lola Munoz group, specializing in unique floral arrangements crafted for every occasion.', '09:00', '21:00', NULL, '+34600555201', 8.50, NULL, 'Open', NULL , 'photos/florists/florist01.png'),
(2, 'Floristeria Lola Munoz 2', 'contact@floristlolamunoz2.com', 'https://lolamunoz2.es/', 'Part of the Lola Munoz group, offering elegant floral designs tailored to client preferences.', '08:00', '20:00', NULL, '+34600555202', 7.25, NULL, 'Open', NULL, 'photos/florists/florist02.png'),
(3, 'Floristeria Lola Munoz 3', 'contact@floristlolamunoz3.com', 'https://lolamunoz3.es/', 'A member of the Lola Munoz group, providing exquisite floral arrangements and reliable customer service.', '10:00', '22:00', NULL, '+34600555203', 6.75, NULL, 'Open', NULL, 'photos/florists/florist03.png'),
(4, 'Floristeria Lola Munoz 4', 'contact@floristlolamunoz4.com', 'https://lolamunoz4.es/', 'Under construction - Temporarily Unavailable.', '06:00', '23:00', NULL, '+34600555204', 0.00, NULL, 'Temporarily Unavailable', NULL, 'photos/florists/florist04.png');
GO



--------------------------------------------------------------------
-- 5. FloristStaff (11): 4 Managers + 7 Collaborators
--------------------------------------------------------------------

INSERT INTO floristStaff (userID, floristID, floristStaffRole) VALUES
(1, 1, 'FloristManager'),
(2, 2, 'FloristManager'),
(3, 3, 'FloristManager'),
(4, 4, 'FloristManager'),
(5, 1, 'FloristCollaborator'),
(6, 1, 'FloristCollaborator'),
(7, 2, 'FloristCollaborator'),
(8, 2, 'FloristCollaborator'),
(9, 3, 'FloristCollaborator'),
(10, 3, 'FloristCollaborator'),
(15, 3, 'FloristCollaborator');
GO

--------------------------------------------------------------------
-- 6. FloristManager (4)
--------------------------------------------------------------------

INSERT INTO floristManager (floristStaffID) VALUES
(1), -- Manager of Florist1
(2), -- Manager of Florist2
(3), -- Manager of Florist3
(4); -- Manager of Florist4
GO

--------------------------------------------------------------------
-- 7. FloristCollaborator (7)
--------------------------------------------------------------------

INSERT INTO floristCollaborator (floristStaffID, floristManagerID) VALUES
(5, 1), -- Collaborator1 managed by Manager1
(6, 1), -- Collaborator2 managed by Manager1
(7, 2), -- Collaborator3 managed by Manager2
(8, 2), -- Collaborator4 managed by Manager2
(9, 3), -- Collaborator5 managed by Manager3
(10, 3), -- Collaborator6 managed by Manager3
(11, 3); -- Collaborator7 managed by Manager3
GO

--------------------------------------------------------------------
-- 8. DeliveryDrivers (5)
--------------------------------------------------------------------

INSERT INTO deliveryDrivers (userID, status, rating) VALUES
(10, 'Available', NULL),
(11, 'On Delivery', NULL),
(12, 'Off-duty', NULL),
(15, 'Available', NULL),
(20, 'Available', NULL);
GO


--------------------------------------------------------------------
-- 9. Vehicles (4)
--------------------------------------------------------------------

INSERT INTO vehicles (vehicleType) VALUES
('Bike'),
('Motorbike'),
('Car'),
('Electric_Scooter');
GO

--------------------------------------------------------------------
-- 10. DeliveryDriverVehicles (8)
-- OBSERVATION: If 'vehicleID' is NULL, it means the delivery driver delivers orders on foot.
--------------------------------------------------------------------

INSERT INTO deliveryDriverVehicles (deliveryDriverID, vehicleID) VALUES
(1, 1),
(1, NULL), -- On Foot
(2, 3),
(3, 4),
(3, NULL), -- On Foot
(4, 2),
(4, NULL), -- On Foot
(5, 4);
GO


--------------------------------------------------------------------
-- 11. Customers (24)
--------------------------------------------------------------------

INSERT INTO customers (userID) VALUES
(5),
(13),
(14),
(15),
(16),
(17),
(18),
(19),
(20),
(21),
(22),
(23),
(24),
(25),
(26),
(27),
(28),
(29),
(30),
(31),
(32),
(33),
(34),
(35),
(36);
GO



--------------------------------------------------------------------
-- 12. Suppliers (2)
--------------------------------------------------------------------

INSERT INTO suppliers (name, email, phoneNumber)
VALUES
('Inmaculada Lorente ', 'inmlorsupplier@gmail.com', '+34623623632'),
('Macarena Toro', 'mactorsupplier@gmail.com', '+34689689689');
GO



--------------------------------------------------------------------
-- 13. Contracts (2)
--------------------------------------------------------------------

INSERT INTO contracts (contractID, floristID, supplierID, contractDate)
VALUES
(1, 1, 1, NULL),               -- Contract with indefinite duration
(2, 1, 2, '2030-12-31');       -- Contract valid until 2030
GO



--------------------------------------------------------------------
-- 14. Products (60) 
-- OBSERVATION: Florists 1, 2, and 3 share 20 products; additionally, Florist 1 has exclusive products that neither Florist 2 nor 3 have (at least for now).
--------------------------------------------------------------------

-- Products for "Floristeria Lola Munoz"
INSERT INTO products (name, description, purchasePrice, salePrice, totalUnitsAvailable, soldUnits, category, priority, photo, floristID, supplierID) VALUES
('Red Rose', 'Fresh red roses perfect for love.', 1.00, 2.50, 100, NULL, 'Single_Flower', 1, 'photos/products/default-singleFlower.jpg', 1, 1),
('White Lily', 'Elegant white lilies for any occasion.', 1.50, 3.00, 80, NULL, 'Single_Flower', 2, 'photos/productsCategories/default-singleFlower.png', 1, 1),
('Yellow Tulip', 'Vibrant tulips that brighten any space.', 0.80, 2.00, 120, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 1, 1),
('Spring Bouquet', 'A beautiful bouquet with a variety of spring flowers.', 10.00, 20.00, 50, NULL, 'Bouquet', NULL, 'photos/products/default-bouquet.jpg', 1, 1),
('Orchid Arrangement', 'Elegant arrangement of exotic orchids.', 15.00, 30.00, 30, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 1, 1),
('Aloe Vera Plant', 'Aloe Vera plant for decoration and benefits.', 5.00, 10.00, 60, NULL, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 1, 1),
('Large Sunflower', 'Large and bright sunflowers.', 0.90, 2.20, 90, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 1, 1),
('Lavender Bunch', 'Bunches of lavender with a relaxing aroma.', 2.00, 4.50, NULL, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 1, 1),
('Jade Bonsai', 'Easy-care jade bonsai.', 8.00, 16.00, 40, 20, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 1, 1),
('Spiky Cactus', 'Resilient cactus with decorative spines.', 3.00, 6.00, 100, NULL, 'Outdoor_Plant', 3, 'photos/productsCategories/default-outdoorPlant.png', 1, 1),
('Festive Bouquet', 'Festive bouquet with vibrant colors.', 12.00, 24.00, 35, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 1, 1),
('Black Orchid', 'Unique and sophisticated black orchid.', 4.00, 8.00, 25, NULL, 'Single_Flower', 4, 'photos/productsCategories/default-singleFlower.png', 1, 1),
('Tropical Bouquet', 'Bouquet with exotic tropical flowers.', 14.00, 28.00, 20, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 1, 1),
('Succulent Plant', 'Variety of succulents for indoors.', 6.00, 12.00, 50, NULL, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 1, 1),
('Funeral Wreath', 'Decorative funeral wreath with fresh flowers.', 10.00, 20.00, 15, NULL, 'Wreath', NULL, 'photos/productsCategories/default-wreath.png', 1, 1),
('Flower Basket', 'Elegant basket filled with selected flowers.', 9.00, 18.00, 30, NULL, 'Basket', 5, 'photos/productsCategories/default-basket.png', 1, 1),
('Purple Iris', 'Beautiful purple irises.', 1.20, 2.80, 80, NULL, 'Single_Flower', 6, 'photos/productsCategories/default-singleFlower.png', 1, 1),
('Blue Hydrangea', 'Lovely blue hydrangeas.', 1.50, 3.50, 70, NULL, 'Single_Flower', 7, 'photos/productsCategories/default-singleFlower.png', 1, 1),
('Gerbera Daisy', 'Bright and cheerful gerbera daisies.', 0.90, 2.00, 100, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 1, 1),
('Orchid Vase', 'Vase arranged with orchids.', 5.00, 10.00, 50, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 1, 1),

-- Products for "Floristeria Lola Munoz 2"
('Red Rose', 'Fresh red roses perfect for love.', 1.00, 2.50, 100, NULL, 'Single_Flower', 1, 'photos/products/default-singleFlower.jpg', 2, 1),
('White Lily', 'Elegant white lilies for any occasion.', 1.50, 3.00, 80, NULL, 'Single_Flower', 2, 'photos/productsCategories/default-singleFlower.png', 2, 1),
('Yellow Tulip', 'Vibrant tulips that brighten any space.', 0.80, 2.00, 120, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 2, 1),
('Spring Bouquet', 'A beautiful bouquet with a variety of spring flowers.', 10.00, 20.00, 50, NULL, 'Bouquet', NULL, 'photos/products/default-bouquet.jpg', 2, 1),
('Orchid Arrangement', 'Elegant arrangement of exotic orchids.', 15.00, 30.00, 30, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 2, 1),
('Aloe Vera Plant', 'Aloe Vera plant for decoration and benefits.', 5.00, 10.00, 60, NULL, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 2, 1),
('Large Sunflower', 'Large and bright sunflowers.', 0.90, 2.20, 90, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 2, 1),
('Lavender Bunch', 'Bunches of lavender with a relaxing aroma.', 2.00, 4.50, 70, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 2, 1),
('Jade Bonsai', 'Easy-care jade bonsai.', 8.00, 16.00, 40, NULL, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 2, 1),
('Spiky Cactus', 'Resilient cactus with decorative spines.', 3.00, 6.00, 100, NULL, 'Outdoor_Plant', 3, 'photos/productsCategories/default-outdoorPlant.png', 2, 1),
('Festive Bouquet', 'Festive bouquet with vibrant colors.', 12.00, 24.00, 35, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 2, 1),
('Black Orchid', 'Unique and sophisticated black orchid.', 4.00, 8.00, 25, NULL, 'Single_Flower', 4, 'photos/productsCategories/default-singleFlower.png', 2, 1),
('Tropical Bouquet', 'Bouquet with exotic tropical flowers.', 14.00, 28.00, 20, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 2, 1),
('Succulent Plant', 'Variety of succulents for indoors.', 6.00, 12.00, 50, NULL, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 2, 1),
('Funeral Wreath', 'Decorative funeral wreath with fresh flowers.', 10.00, 20.00, 15, NULL, 'Wreath', NULL, 'photos/productsCategories/default-wreath.png', 2, 1),
('Flower Basket', 'Elegant basket filled with selected flowers.', 9.00, 18.00, 30, NULL, 'Basket', 5, 'photos/productsCategories/default-basket.png', 2, 1),
('Purple Iris', 'Beautiful purple irises.', 1.20, 2.80, 80, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 2, 1),
('Blue Hydrangea', 'Lovely blue hydrangeas.', 1.50, 3.50, 70, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 2, 1),
('Gerbera Daisy', 'Bright and cheerful gerbera daisies.', 0.90, 2.00, 100, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 2, 1),
('Orchid Vase', 'Vase arranged with orchids.', 5.00, 10.00, 50, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 2, 1),

-- Products for "Floristeria Lola Munoz 3"
('Red Rose', 'Fresh red roses perfect for love.', 1.00, 2.50, 100, NULL, 'Single_Flower', 1, 'photos/products/default-singleFlower.jpg', 3, 1),
('White Lily', 'Elegant white lilies for any occasion.', 1.50, 3.00, 80, NULL, 'Single_Flower', 2, 'photos/productsCategories/default-singleFlower.png', 3, 1),
('Yellow Tulip', 'Vibrant tulips that brighten any space.', 0.80, 2.00, 120, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 3, 1),
('Spring Bouquet', 'A beautiful bouquet with a variety of spring flowers.', 10.00, 20.00, 50, NULL, 'Bouquet', NULL, 'photos/products/default-bouquet.jpg', 3, 1),
('Orchid Arrangement', 'Elegant arrangement of exotic orchids.', 15.00, 30.00, 30, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 3, 1),
('Aloe Vera Plant', 'Aloe Vera plant for decoration and benefits.', 5.00, 10.00, 60, NULL, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 3, 1),
('Large Sunflower', 'Large and bright sunflowers.', 0.90, 2.20, 90, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 3, 1),
('Lavender Bunch', 'Bunches of lavender with a relaxing aroma.', 2.00, 4.50, 70, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 3, 1),
('Jade Bonsai', 'Easy-care jade bonsai.', 8.00, 16.00, 40, NULL, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 3, 1),
('Spiky Cactus', 'Resilient cactus with decorative spines.', 3.00, 6.00, 100, NULL, 'Outdoor_Plant', 3, 'photos/productsCategories/default-outdoorPlant.png', 3, 1),
('Festive Bouquet', 'Festive bouquet with vibrant colors.', 12.00, 24.00, 35, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 3, 1),
('Black Orchid', 'Unique and sophisticated black orchid.', 4.00, 8.00, 25, NULL, 'Single_Flower', 4, 'photos/productsCategories/default-singleFlower.png', 3, 1),
('Tropical Bouquet', 'Bouquet with exotic tropical flowers.', 14.00, 28.00, 20, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 3, 1),
('Succulent Plant', 'Variety of succulents for indoors.', 6.00, 12.00, 50, NULL, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 3, 1),
('Funeral Wreath', 'Decorative funeral wreath with fresh flowers.', 10.00, 20.00, 15, NULL, 'Wreath', NULL, 'photos/productsCategories/default-wreath.png', 3, 1),
('Flower Basket', 'Elegant basket filled with selected flowers.', 9.00, 18.00, 30, NULL, 'Basket', 5, 'photos/productsCategories/default-basket.png', 3, 1),
('Purple Iris', 'Beautiful purple irises.', 1.20, 2.80, 80, NULL, 'Single_Flower', 6, 'photos/productsCategories/default-singleFlower.png', 3, 1),
('Blue Hydrangea', 'Lovely blue hydrangeas.', 1.50, 3.50, 70, NULL, 'Single_Flower', 7, 'photos/productsCategories/default-singleFlower.png', 3, 1),
('Gerbera Daisy', 'Bright and cheerful gerbera daisies.', 0.90, 2.00, 100, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 3, 1),
('Orchid Vase', 'Vase arranged with orchids.', 5.00, 10.00, 50, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 3, 1),

-- Exclusive products for "Floristeria Lola Munoz"
-- Wreath
('Golden Autumn Wreath', 'A vibrant wreath made with orange and gold leaves, perfect for fall decoration.', 15.00, 30.00, 20, NULL, 'Wreath', 8, 'photos/productsCategories/default-wreath.png', 1, 2),
('Winter Wonderland Wreath', 'A frosty wreath with white flowers, pinecones, and glittering accents.', 18.00, 36.00, 15, NULL, 'Wreath', NULL, 'photos/productsCategories/default-wreath.png', 1, 2),
('Spring Blossom Wreath', 'A colorful wreath adorned with fresh spring flowers and greenery.', 20.00, 40.00, 25, NULL, 'Wreath', NULL, 'photos/productsCategories/default-wreath.png', 1, 2),
('Eternal Love Wreath', 'An elegant funeral wreath with white roses and lilies.', 25.00, 50.00, 10, NULL, 'Wreath', NULL, 'photos/productsCategories/default-wreath.png', 1, 2),
-- Bouquet
('Romantic Dreams Bouquet', 'A bouquet with red and pink roses, perfect for romantic occasions.', 12.00, 24.00, 30, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 1, 2),
('Sunny Delight Bouquet', 'A cheerful arrangement of yellow tulips and daisies.', 10.00, 20.00, 40, NULL, 'Bouquet', NULL, 'photos/productsCategories/default-bouquet.png', 1, 2),
('Tropical Bliss Bouquet', 'An exotic bouquet with tropical flowers like heliconias and orchids.', 18.00, 36.00, 20, NULL, 'Bouquet', 9, 'photos/productsCategories/default-bouquet.png', 1, 2),
-- Accessory
('Decorative Flower Pot', 'A beautifully designed pot for indoor plants.', 5.00, 10.00, 50, NULL, 'Accessory', NULL, 'photos/productsCategories/default-accessory.png', 1, 2),
('Rustic Flower Stand', 'A wooden stand to display flowers elegantly.', 15.00, 30.00, 15, NULL, 'Accessory', 10, 'photos/productsCategories/default-accessory.png', 1, 2),
('Garden Pruning Shears', 'High-quality shears for pruning flowers and plants.', 8.00, 16.00, 60, NULL, 'Accessory', NULL, 'photos/productsCategories/default-accessory.png', 1, 2),
('Watering Can', 'A metal watering can with a stylish design.', 12.00, 24.00, 40, NULL, 'Accessory', 11, 'photos/productsCategories/default-accessory.png', 1, 2),
('Floral Ribbon Pack', 'Set of decorative ribbons for flower arrangements.', 3.00, 6.00, 100, NULL, 'Accessory', NULL, 'photos/productsCategories/default-accessory.png', 1, 2),
('Gift Wrapping Kit', 'A kit with wrapping paper and ribbons for bouquets.', 7.00, 14.00, 40, NULL, 'Accessory', NULL, 'photos/productsCategories/default-accessory.png', 1, 2),
('Flower Care Kit', 'Includes plant food, scissors, and a small spray bottle.', 10.00, 20.00, 30, NULL, 'Accessory', 12, 'photos/productsCategories/default-accessory.png', 1, 2),
('Ceramic Vase', 'A hand-painted ceramic vase for floral displays.', 18.00, 36.00, 20, NULL, 'Accessory', NULL, 'photos/productsCategories/default-accessory.png', 1, 2),
-- Indoor Plant
('Snake Plant', 'A low-maintenance plant ideal for indoor spaces.', 10.00, 20.00, 25, NULL, 'Indoor_Plant', 13, 'photos/productsCategories/default-indoorPlant.png', 1, 2),
('Peace Lily', 'A lush indoor plant with calming white blooms.', 15.00, 30.00, 20, NULL, 'Indoor_Plant', NULL, 'photos/productsCategories/default-indoorPlant.png', 1, 2),
-- Outdoor Plant
('Gardenia Bush', 'A fragrant bush with white gardenia flowers.', 20.00, 40.00, 15, NULL, 'Outdoor_Plant', NULL, 'photos/productsCategories/default-outdoorPlant.png', 1, 2),
('Boxwood Shrub', 'An evergreen shrub perfect for outdoor landscaping.', 12.00, 24.00, 30, NULL, 'Outdoor_Plant', 14, 'photos/productsCategories/default-outdoorPlant.png', 1, 2),
-- Basket
('Picnic Flower Basket', 'A wicker basket filled with seasonal flowers.', 20.00, 40.00, 20, NULL, 'Basket', NULL, 'photos/productsCategories/default-basket.png', 1, 2),
('Gourmet Gift Basket', 'A basket with flowers and gourmet treats.', 25.00, 50.00, 15, NULL, 'Basket', 15, 'photos/productsCategories/default-basket.png', 1, 2),
('Fruit and Flower Basket', 'A combination of fresh fruits and flowers.', 22.00, 44.00, 18, NULL, 'Basket', 16, 'photos/productsCategories/default-basket.png', 1, 2),
('Festive Flower Basket', 'A basket with festive-themed flowers and decorations.', 18.00, 36.00, 20, NULL, 'Basket', NULL, 'photos/productsCategories/default-basket.png', 1, 2),
-- Single Flower
('White Calla Lily', 'Elegant single-stemmed white calla lily.', 3.00, 6.00, 50, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 1, 2),
('Bright Red Carnation', 'A vibrant single red carnation.', 2.00, 4.00, 60, NULL, 'Single_Flower', NULL, 'photos/productsCategories/default-singleFlower.png', 1, 2);
GO


--------------------------------------------------------------------
-- 15. Orders (49)
--------------------------------------------------------------------

SET DATEFORMAT 'YMD'

-- Insertar pedidos con el estado y paymentStatus actualizado
INSERT INTO orders (creationDateTime, acceptanceDateTime, shippingDateTime, shippingCost, totalPrice, orderStatus, paymentStatus, packagingType, issueMessage, customerID, floristID, deliveryDriverID) VALUES
-- Pending Orders
('2024-01-01 10:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Not Selected', 'Standard', NULL, 1, 1, NULL),
('2024-01-02 11:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Not Selected', 'EcoFriendly', NULL, 2, 2, NULL),
('2024-01-03 12:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Pending', 'Standard', NULL, 3, 3, NULL),
-- InPreparation Orders (paymentStatus = Completed)
('2024-01-04 09:30:00', '2024-01-04 10:00:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 4, 1, 1),
('2024-01-05 10:15:00', '2024-01-05 10:45:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'EcoFriendly', NULL, 5, 2, 2),
('2024-01-06 14:20:00', '2024-01-06 14:50:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 6, 3, 3),
-- OutForDelivery Orders (paymentStatus = Completed)
('2024-01-07 08:00:00', '2024-01-07 08:30:00', '2024-01-07 09:00:00', NULL, NULL, 'OutForDelivery', 'Completed', 'Standard', 'Late delivery', 7, 1, 1),
('2024-01-08 09:45:00', '2024-01-08 10:15:00', '2024-01-08 10:45:00', NULL, NULL, 'OutForDelivery', 'Completed', 'EcoFriendly', NULL, 8, 2, 2),
('2024-01-09 13:00:00', '2024-01-09 13:30:00', '2024-01-09 14:00:00', NULL, NULL, 'OutForDelivery', 'Completed', 'Standard', 'Damaged flowers', 9, 3, 3),
-- Delivered Orders (paymentStatus = Completed)
('2024-01-07 08:00:00', '2024-01-07 08:30:00', '2024-01-07 09:00:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', 'Late delivery', 7, 1, 1), 
('2024-01-08 09:45:00', '2024-01-08 10:15:00', '2024-01-08 10:45:00', NULL, NULL, 'Delivered', 'Completed', 'EcoFriendly', NULL, 8, 2, 2),
('2024-01-09 13:00:00', '2024-01-09 13:30:00', '2024-01-09 14:00:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', 'Damaged flowers', 9, 3, 3),
-- Repetir para alcanzar 45 pedidos, asegurando al menos 3 con issueMessage
('2024-01-10 10:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Not Selected', 'Standard', NULL, 10, 1, NULL),
('2024-01-11 11:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Pending', 'EcoFriendly', NULL, 11, 2, NULL),
('2024-01-12 12:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Not Selected', 'Standard', NULL, 12, 3, NULL),
('2024-01-13 09:30:00', '2024-01-13 10:00:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 13, 1, 1),
('2024-01-14 10:15:00', '2024-01-14 10:45:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'EcoFriendly', NULL, 14, 2, 2),
('2024-01-15 14:20:00', '2024-01-15 14:50:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 15, 3, 3),
('2024-01-16 08:00:00', '2024-01-16 08:30:00', '2024-01-16 09:00:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', NULL, 16, 1, 1),
('2024-01-17 09:45:00', '2024-01-17 10:15:00', '2024-01-17 10:45:00', NULL, NULL, 'Delivered', 'Completed', 'EcoFriendly', 'Incorrect order', 17, 2, 2),
('2024-01-18 13:00:00', '2024-01-18 13:30:00', '2024-01-18 14:00:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', NULL, 18, 3, 3),
('2024-01-19 10:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Pending', 'Standard', NULL, 19, 1, NULL),
('2024-01-20 11:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Not Selected', 'EcoFriendly', NULL, 20, 2, NULL),
('2024-01-21 12:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Not Selected', 'Standard', NULL, 21, 3, NULL),
('2024-01-22 09:30:00', '2024-01-22 10:00:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 22, 1, 1),
('2024-01-23 10:15:00', '2024-01-23 10:45:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'EcoFriendly', NULL, 23, 2, 2),
('2024-01-24 14:20:00', '2024-01-24 14:50:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 24, 3, 3),
('2024-01-25 08:00:00', '2024-01-25 08:30:00', '2024-01-25 09:00:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', 'Missing items', 24, 1, 1),
('2024-01-26 09:45:00', '2024-01-26 10:15:00', '2024-01-26 10:45:00', NULL, NULL, 'Delivered', 'Completed', 'EcoFriendly', NULL, 1, 2, 2),
('2024-01-27 13:00:00', '2024-01-27 13:30:00', '2024-01-27 14:00:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', NULL, 2, 3, 3),
('2024-01-28 10:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Not Selected', 'Standard', NULL, 3, 1, NULL),
('2024-01-29 11:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Pending', 'EcoFriendly', NULL, 4, 2, NULL),
('2024-01-30 12:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Not Selected', 'Standard', NULL, 5, 3, NULL),
('2024-01-31 09:30:00', '2024-01-31 10:00:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 6, 1, 1),
('2024-02-01 10:15:00', '2024-02-01 10:45:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'EcoFriendly', NULL, 7, 2, 2),
('2024-02-02 14:20:00', '2024-02-02 14:50:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 8, 3, 3),
('2024-02-03 08:00:00', '2024-02-03 08:30:00', '2024-02-03 09:00:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', NULL, 9, 1, 1),
('2024-02-04 09:45:00', '2024-02-04 10:15:00', '2024-02-04 10:45:00', NULL, NULL, 'Delivered', 'Completed', 'EcoFriendly', NULL, 10, 2, 2),
('2024-02-05 13:00:00', '2024-02-05 13:30:00', '2024-02-05 14:00:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', NULL, 11, 3, 3),
('2024-02-06 10:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Pending', 'Standard', NULL, 12, 1, NULL),
('2024-02-07 11:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Not Selected', 'EcoFriendly', NULL, 13, 2, NULL),
('2024-02-08 12:00:00', NULL, NULL, NULL, NULL, 'Pending', 'Pending', 'Standard', NULL, 14, 3, NULL),
('2024-02-09 09:30:00', '2024-02-09 10:00:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 15, 1, 1),
('2024-02-10 10:15:00', '2024-02-10 10:45:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'EcoFriendly', NULL, 16, 2, 2),
('2024-02-11 14:20:00', '2024-02-11 14:50:00', NULL, NULL, NULL, 'InPreparation', 'Completed', 'Standard', NULL, 17, 3, 3),
('2024-02-12 08:00:00', '2024-02-12 08:30:00', '2024-02-12 09:00:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', 'Late delivery', 18, 1, 1),
('2024-02-13 09:45:00', '2024-02-13 10:15:00', '2024-02-13 10:45:00', NULL, NULL, 'Delivered', 'Completed', 'EcoFriendly', NULL, 19, 2, 2),
('2024-02-14 13:00:00', '2024-02-14 13:15:00', '2024-02-14 13:20:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', NULL, 20, 3, 3),
('2024-02-14 13:35:00', '2024-02-14 13:40:00', '2024-02-14 13:55:00', NULL, NULL, 'Delivered', 'Completed', 'Standard', NULL, 25, 3, 3);
GO


--------------------------------------------------------------------
-- 16. OrderDetails (49)
-- OBSERVATION: Each Order must have its OrderDetail
--------------------------------------------------------------------

INSERT INTO orderDetails (productQuantity, totalProductPrice, orderID, productID) VALUES
(2, NULL, 1, 1),
(2, NULL, 1, 18),
(3, NULL, 2, 21),
(5, NULL, 3, 45),
(2, NULL, 4, 4),
(2, NULL, 4, 13),
(2, NULL, 4, 9),
(1, NULL, 5, 25),
(4, NULL, 6, 56),
(2, NULL, 7, 7),
(3, NULL, 8, 28),
(1, NULL, 9, 49),
(5, NULL, 10, 10),
(5, NULL, 10, 5),
(5, NULL, 10, 14),
(5, NULL, 10, 20),
(2, NULL, 11, 31),
(1, NULL, 12, 42),
(3, NULL, 13, 13),
(2, NULL, 14, 24),
(4, NULL, 15, 45),
(4, NULL, 15, 59),
(2, NULL, 16, 16),
(2, NULL, 16, 7),
(2, NULL, 16, 17),
(3, NULL, 17, 37),
(1, NULL, 18, 48),
(2, NULL, 19, 19),
(3, NULL, 20, 31),
(3, NULL, 20, 27),
(3, NULL, 20, 23),
(3, NULL, 20, 29),
(1, NULL, 21, 51),
(4, NULL, 22, 3),
(2, NULL, 23, 24),
(3, NULL, 24, 45),
(1, NULL, 25, 6),
(1, NULL, 25, 10),
(1, NULL, 25, 16),
(2, NULL, 26, 37),
(3, NULL, 27, 58),
(5, NULL, 28, 9),
(2, NULL, 29, 30),
(3, NULL, 30, 51),
(1, NULL, 31, 12),
(2, NULL, 32, 23),
(2, NULL, 32, 34),
(2, NULL, 32, 28),
(3, NULL, 33, 46),
(4, NULL, 34, 5),
(2, NULL, 35, 26),
(3, NULL, 36, 37),
(1, NULL, 37, 18),
(2, NULL, 38, 39),
(3, NULL, 39, 56),
(3, NULL, 39, 57),
(3, NULL, 39, 60),
(2, NULL, 40, 2),
(3, NULL, 41, 23),
(4, NULL, 42, 41),
(1, NULL, 43, 5),
(2, NULL, 44, 26),
(3, NULL, 45, 37),
(3, NULL, 45, 59),
(1, NULL, 46, 20),
(1, NULL, 47, 40),
(1, NULL, 48, 60),
(1, NULL, 48, 55),
(1, NULL, 48, 50),
(1, NULL, 48, 45),
(1, NULL, 49, 42);
GO



--------------------------------------------------------------------
-- 17. WorkingDays (26)
--------------------------------------------------------------------

INSERT INTO workingDays (floristEntryHour, floristExitHour, dayOfTheWeek, floristID) VALUES
('09:00', '21:00', 'Monday', 1),
('09:00', '21:00', 'Tuesday', 1),
('09:00', '21:00', 'Wednesday', 1),
('09:00', '21:00', 'Thursday', 1),
('09:00', '21:00', 'Friday', 1),
('10:00', '18:00', 'Saturday', 1),
('10:00', '16:00', 'Sunday', 1),
('08:00', '20:00', 'Monday', 2),
('08:00', '20:00', 'Tuesday', 2),
('08:00', '20:00', 'Wednesday', 2),
('08:00', '20:00', 'Thursday', 2),
('08:00', '20:00', 'Friday', 2),
('10:00', '16:00', 'Saturday', 2),
('12:00', '14:00', 'Sunday', 2),
('10:00', '22:00', 'Monday', 3),
('10:00', '22:00', 'Tuesday', 3),
('10:00', '22:00', 'Wednesday', 3),
('10:00', '22:00', 'Thursday', 3),
('10:00', '22:00', 'Friday', 3),
('11:00', '20:00', 'Saturday', 3),
('12:00', '18:00', 'Sunday', 3),
('06:00', '23:00', 'Monday', 4),
('06:00', '23:00', 'Tuesday', 4),
('06:00', '23:00', 'Wednesday', 4),
('06:00', '23:00', 'Thursday', 4),
('06:00', '23:00', 'Friday', 4);
GO


--------------------------------------------------------------------
-- 18. EmployeeWorkingDays (19)
-- OBSERVATION: FloristStaff (whether managers or collaborators) and DeliveryDrivers are considered employees.
--------------------------------------------------------------------

INSERT INTO employeeWorkingDays (employeeEntryHour, employeeExitHour, hoursWorked, userID, workingDayID) VALUES
('09:00', '16:00', NULL, 1, 1),
('12:00', '19:00', NULL, 1, 2),
('11:00', '18:00', NULL, 1, 3),
('09:00', '16:00', NULL, 1, 4),
('09:00', '14:00', NULL, 1, 5),
('10:00', '15:00', NULL, 2, 13),
('10:00', '16:00', NULL, 2, 14),
('12:00', '17:00', NULL, 2, 10),
('10:00', '13:00', NULL, 2, 11),
('09:00', '17:00', NULL, 2, 12),
('11:00', '16:00', NULL, 3, 15),
('10:00', '15:00', NULL, 3, 16),
('10:00', '14:00', NULL, 3, 20),
('11:00', '15:00', NULL, 3, 21),
('11:00', '17:00', NULL, 3, 19),
('09:00', '17:00', NULL, 4, 22),
('09:00', '17:00', NULL, 4, 23),
('10:00', '16:00', NULL, 4, 24),
('10:00', '18:00', NULL, 4, 25),
('09:00', '12:00', NULL, 5, 1),
('16:00', '20:00', NULL, 5, 3),
('09:00', '11:00', NULL, 6, 2),
('13:00', '19:00', NULL, 6, 4),
('09:00', '12:00', NULL, 7, 8),
('13:00', '18:00', NULL, 7, 14),
('10:00', '15:00', NULL, 8, 11),
('17:00', '20:00', NULL, 8, 13),
('10:00', '13:00', NULL, 9, 15),
('15:00', '20:00', NULL, 9, 16),
('09:00', '11:00', NULL, 10, 15),
('12:00', '18:00', NULL, 10, 16),
('09:00', '17:00', NULL, 10, 17),
('10:00', '18:00', NULL, 10, 18),
('09:00', '14:00', NULL, 11, 16),
('14:00', '18:00', NULL, 11, 19),
('10:00', '16:00', NULL, 11, 20),
('10:00', '18:00', NULL, 11, 21),
('09:00', '12:00', NULL, 12, 17),
('10:00', '16:00', NULL, 12, 18);
GO

--------------------------------------------------------------------
-- 19. EmployeeWorkingHours (14)
-- OBSERVATION: The assignment of working hours must comply with the maximum limit of 8 hours per day and 40 hours per week.
--------------------------------------------------------------------

INSERT INTO employeeWorkingHours (userID, workingHours) VALUES
(1, NULL),
(2, NULL),
(3, NULL),
(4, NULL),
(5, NULL),
(6, NULL),
(7, NULL),
(8, NULL),
(9, NULL),
(10, NULL),
(11, NULL),
(12, NULL),
(15, NULL),
(20, NULL);
GO


--------------------------------------------------------------------
-- 20. DeliveryDriverRatings (16)
-- OBSERVATION: Only orders marked as 'Delivered' and 'Completed' can be rated.
--------------------------------------------------------------------

INSERT INTO deliveryDriverRatings (rating, deliveryDriverID, orderID) VALUES
('Good', 1, 10),
('Acceptable', 2, 11),
('Bad', 3, 12),
('Good', 1, 19),
('Acceptable', 2, 20),
('Good', 3, 21),
('Acceptable', 1, 28),
('Good', 2, 29),
('Acceptable', 3, 30),
('Good', 1, 37),
('Acceptable', 2, 38),
('Good', 3, 39),
('Bad', 1, 46),
('Good', 2, 47),
('Acceptable', 3, 48),
('Good', 3, 49);
GO


--------------------------------------------------------------------
-- 21. FloristRatings (16)
-- OBSERVATION: Only orders marked as 'Delivered' and 'Completed' can be rated.
--------------------------------------------------------------------

INSERT INTO floristRatings (rating, floristID, orderID) VALUES
(4, 1, 10),
(5, 2, 11),
(4, 3, 12),
(3, 1, 19),
(1, 2, 20),
(4, 3, 21),
(3, 1, 28),
(4, 2, 29),
(5, 3, 30),
(4, 1, 37),
(4, 2, 38),
(5, 3, 39),
(4, 1, 46),
(5, 2, 47),
(5, 3, 48),
(2, 3, 49);
GO

/*
************************************
***** UPDATE OF DERIVED VALUES *****
************************************
*/

--------------------------------------------------------------------------------
-- 1) Update 'postalAddress' in 'florists' by concatenating fields from 'locations'
--------------------------------------------------------------------------------
update florists
set postalAddress = concat(
    l.street, ', ', 
    cast(l.number as int), ', ', 
    case when l.floor is not null then concat(l.floor, ', ') else '' end,
    case when l.apartment is not null then concat(l.apartment, ', ') else '' end,
    l.postalCode, ', ', 
    l.city, ', ', 
    case when l.province is not null then concat(l.province, ', ') else '' end,
    l.country
)
from florists f
inner join floriststaff fs on fs.floristID = f.floristID
inner join floristmanager fm on fm.floriststaffID = fs.floriststaffID
inner join userlocation ul on ul.userID = fs.userID
inner join locations l on l.locationID = ul.locationID;

--------------------------------------------------------------------------------
-- 2) Update 'rating' in 'deliveryDrivers' by concatenating all their ratings
--------------------------------------------------------------------------------
update deliveryDrivers
set rating = (
    select string_agg(dr.rating, ', ')
    from deliveryDriverRatings dr
    where dr.deliveryDriverID = deliveryDrivers.deliveryDriverID
)
where exists (
    select 1 
    from deliveryDriverRatings dr
    where dr.deliveryDriverID = deliveryDrivers.deliveryDriverID
);

--------------------------------------------------------------------------------
-- 3) Update 'rating' in 'florists' by taking the average of all florist ratings
--------------------------------------------------------------------------------
update f
set f.rating = (
    select round(avg(fr.rating), 1)  -- round to 1 decimal place
    from floristRatings fr
    where fr.floristID = f.floristID
)
from florists f;

--------------------------------------------------------------------------------
-- 4) Calculate 'hoursWorked' for each 'employeeWorkingDay' based on entry/exit time
--------------------------------------------------------------------------------
update employeeWorkingDays
set hoursWorked = datediff(hour, ewd.employeeEntryHour, ewd.employeeExitHour)
from employeeWorkingDays ewd;

--------------------------------------------------------------------------------
-- 5) Compute 'workingHours' string (Monday-Sunday) for each employee in 'employeeWorkingHours'
--------------------------------------------------------------------------------
update employeeWorkingHours
set workingHours = (
    select concat(
        max(case when wd.dayOfTheWeek = 'Monday'    then cast(ewd.hoursWorked as nvarchar) else '0' end), ',',
        max(case when wd.dayOfTheWeek = 'Tuesday'   then cast(ewd.hoursWorked as nvarchar) else '0' end), ',',
        max(case when wd.dayOfTheWeek = 'Wednesday' then cast(ewd.hoursWorked as nvarchar) else '0' end), ',',
        max(case when wd.dayOfTheWeek = 'Thursday'  then cast(ewd.hoursWorked as nvarchar) else '0' end), ',',
        max(case when wd.dayOfTheWeek = 'Friday'    then cast(ewd.hoursWorked as nvarchar) else '0' end), ',',
        max(case when wd.dayOfTheWeek = 'Saturday'  then cast(ewd.hoursWorked as nvarchar) else '0' end), ',',
        max(case when wd.dayOfTheWeek = 'Sunday'    then cast(ewd.hoursWorked as nvarchar) else '0' end)
    )
    from employeeWorkingDays ewd
    inner join workingDays wd on ewd.workingDayID = wd.workingDayID
    where ewd.userID = ewh.userID
    group by ewd.userID
)
from employeeWorkingHours ewh;

--------------------------------------------------------------------------------
-- 6) Compute 'totalProductPrice' in 'orderDetails' based on 'salePrice', quantity, and discounts
--------------------------------------------------------------------------------
update orderDetails
set totalProductPrice = (
    case 
        when od.productQuantity = 2 then (p.salePrice * od.productQuantity) * 0.95  -- 5% discount
        when od.productQuantity = 3 then (p.salePrice * od.productQuantity) * 0.90  -- 10% discount
        when od.productQuantity >= 5 then (p.salePrice * od.productQuantity) * 0.80 -- 20% discount
        else p.salePrice * od.productQuantity                                       -- no discount
    end
)
from orderDetails od
inner join products p on od.productID = p.productID;

--------------------------------------------------------------------------------
-- 7) Update 'totalPrice' in 'orders' by adding shippingCost if total < 20
--------------------------------------------------------------------------------
update o
set o.totalPrice = (
    case
        when productTotal > 20 then productTotal
        else productTotal + f.shippingCost
    end
)
from orders o
inner join (
    -- calculate sum of 'totalProductPrice' for all items in each order
    select od.orderID, sum(od.totalProductPrice) as productTotal
    from orderDetails od
    group by od.orderID
) as productSums on o.orderID = productSums.orderID
inner join florists f on o.floristID = f.floristID;

--------------------------------------------------------------------------------
-- 8) Set 'shippingCost' to 0 if 'totalPrice' > 20, otherwise keep florist's shipping cost
--------------------------------------------------------------------------------
update orders
set shippingCost = case 
    when totalPrice > 20 then 0
    else (
        select shippingCost
        from florists
        where florists.floristID = orders.floristID
    )
end
where floristID is not null;

--------------------------------------------------------------------------------
-- 9) Update 'averageServiceTime' for each florist: average of (shippingDateTime - acceptanceDateTime)
--------------------------------------------------------------------------------
update florists
set averageServiceTime = (
    select avg(datediff(minute, o.acceptanceDateTime, o.shippingDateTime)) 
    from orders o
    where o.floristID = florists.floristID
      and o.acceptanceDateTime is not null
      and o.shippingDateTime is not null
)
where exists (
    select 1
    from orders o
    where o.floristID = florists.floristID
      and o.acceptanceDateTime is not null
      and o.shippingDateTime is not null
);

--------------------------------------------------------------------------------
-- 10) Update products: first 'soldUnits' (total units ordered), then 'totalUnitsAvailable'
--------------------------------------------------------------------------------
-- 10a) Calculate 'soldUnits' by summing 'productQuantity' from 'orderDetails'
update p
set p.soldUnits = (
    select sum(od.productQuantity)
    from orderDetails od
    where od.productID = p.productID
    group by od.productID
)
from products p;

-- 10b) Decrease 'totalUnitsAvailable' by 'soldUnits'
update p
set p.totalUnitsAvailable = p.totalUnitsAvailable - p.soldUnits
from products p
where p.soldUnits > 0;


/*
************************************
***** RETRIEVING FILLED TABLES *****
************************************
*/

/*
SELECT * FROM locations
SELECT * FROM users
SELECT * FROM florists
SELECT * FROM userLocation
SELECT * FROM customers
SELECT * FROM deliveryDrivers
SELECT * FROM floristStaff
SELECT * FROM floristManager
SELECT * FROM floristCollaborator
SELECT * FROM vehicles
SELECT * FROM deliveryDriverVehicles
SELECT * FROM suppliers
SELECT * FROM floristSupplierContracts
SELECT * FROM products
SELECT * FROM orders
SELECT * FROM orderDetails
SELECT * FROM workingDays
SELECT * FROM employeeWorkingDays
SELECT * FROM employeeWorkingHours
SELECT * FROM deliveryDriverRatings
SELECT * FROM floristRatings
GO
*/