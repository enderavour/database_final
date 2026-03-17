-- All tables creation
-- Role and User tables are called RoleRelation and UserRelation, because of 
-- reserved keywords in MSSQL

-- Role
CREATE TABLE RoleRelation(
	RoleID INT PRIMARY KEY IDENTITY(1, 1),
	RoleName NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Company(
	CompanyID INT PRIMARY KEY IDENTITY(1, 1),
	CompanyName NVARCHAR(100) NOT NULL UNIQUE
);

-- User
CREATE TABLE UserRelation(
	UserID INT PRIMARY KEY IDENTITY(1, 1),
	UserName NVARCHAR(100) NOT NULL,
	Email NVARCHAR(100) NOT NULL UNIQUE,
	RoleID INT NOT NULL,
	CompanyID INT NOT NULL,
	FOREIGN KEY (RoleID) REFERENCES RoleRelation(RoleID),
	FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID)
);

CREATE TABLE Warehouse(
	WarehouseID INT PRIMARY KEY IDENTITY(1, 1),
	WarehouseName NVARCHAR(100) NOT NULL,
	WarehouseAddress NVARCHAR(100) NOT NULL,
	CompanyID INT NOT NULL,
	FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID)
);

CREATE TABLE Supplier(
	SupplierID INT PRIMARY KEY IDENTITY(1, 1),
	SupplierName NVARCHAR(100) NOT NULL,
	ContactInfo NVARCHAR(255)
);

-- Product
CREATE TABLE ProductRelation(
	ProductID INT PRIMARY KEY IDENTITY(1, 1),
	ProductName NVARCHAR(100) NOT NULL,
	ProductType NVARCHAR(50),
	Brand NVARCHAR(30) NOT NULL,
	Characteristics NVARCHAR(255),
	ShelfLifeDays INT,
	SupplierID INT NOT NULL,
);

CREATE TABLE Inventory(
	InventoryID INT PRIMARY KEY IDENTITY(1, 1),
	ProductID INT NOT NULL,
	WarehouseID INT NOT NULL,
	Quantity INT NOT NULL CHECK (Quantity >= 0),
	LastUpdated	DATETIME NOT NULL DEFAULT GETDATE(),
	FOREIGN KEY (ProductID) REFERENCES ProductRelation(ProductID),
	FOREIGN KEY (WarehouseID) REFERENCES Warehouse(WarehouseID)
);

CREATE TABLE ProductMovement(
	MovementID INT PRIMARY KEY IDENTITY(1, 1),
	ProductID INT NOT NULL,
	FromWarehouseID INT,
	ToWarehouseID INT,
	Quantity INT NOT NULL CHECK (Quantity > 0),
	MovementDate DATETIME NOT NULL DEFAULT GETDATE(),
	PerformedBy INT NOT NULL,
	FOREIGN KEY (ProductID) REFERENCES ProductRelation(ProductID),
	FOREIGN KEY (FromWarehouseID) REFERENCES Warehouse(WarehouseID),
	FOREIGN KEY (ToWarehouseID) REFERENCES Warehouse(WarehouseID),
	FOREIGN KEY (PerformedBy) REFERENCES UserRelation(UserID)
);


CREATE TABLE Forecast(
	ForecastID INT PRIMARY KEY IDENTITY(1, 1),
	ProductID INT NOT NULL,
	WarehouseID INT NOT NULL,
	ForecastDate DATE NOT NULL,
	PredictedDemand INT NOT NULL CHECK (PredictedDemand >= 0),
	CreatedBy INT NOT NULL,
	FOREIGN KEY (ProductID) REFERENCES ProductRelation(ProductID),
	FOREIGN KEY (WarehouseID) REFERENCES Warehouse(WarehouseID),
	FOREIGN KEY (CreatedBy) REFERENCES UserRelation(UserID)
);


CREATE TABLE SupplierProduct(
	SupplierProductID INT PRIMARY KEY IDENTITY(1, 1),
	SupplierID INT NOT NULL,
	ProductID INT NOT NULL,
	Price DECIMAL(18, 2) NOT NULL CHECK (Price >= 0),
	FOREIGN KEY (ProductID) REFERENCES ProductRelation(ProductID),
	FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)
);

CREATE TABLE ReplenishmentRequest(
	RequestID INT PRIMARY KEY IDENTITY(1, 1),
	ProductID INT NOT NULL,
	WarehouseID INT NOT NULL,
	Quantity INT NOT NULL CHECK (Quantity >= 0),
	RequestDate DATETIME NOT NULL DEFAULT GETDATE(),
	Status NVARCHAR(20) NOT NULL CHECK (Status IN ('pending', 'ordered', 'delivered')),
	CreatedBy INT NOT NULL,
	FOREIGN KEY (ProductID) REFERENCES ProductRelation(ProductID),
	FOREIGN KEY (WarehouseID) REFERENCES Warehouse(WarehouseID),
	FOREIGN KEY (CreatedBy) REFERENCES UserRelation(UserID)
);

-- Inserting

INSERT INTO RoleRelation (RoleName) VALUES 
('Administrator'),
('Storekeeper'),
('Manager'),
('Analyst'),
('Sales Rep'),
('HR Specialist'),
('Accountant'),
('IT Support'),
('Engineer'),
('Security Officer'),
('Logistics Coordinator'),
('Procurement Officer'),
('Quality Inspector'),
('Technician'),
('Supervisor'),
('Operations Manager'),
('Finance Manager'),
('Receptionist'),
('Driver'),
('Janitor'),
('Inventory Manager'),
('Marketing Manager'),
('Product Designer'),
('Consultant'),
('Customer Support'),
('Legal Advisor'),
('Trainer'),
('Project Lead'),
('Business Analyst'),
('Data Scientist');

INSERT INTO Company (CompanyName) VALUES 
('TechCorp'),
('FoodMasters'),
('BuildIt Ltd.'),
('HealthFirst Inc.'),
('AutoMakers'),
('AgroGrow'),
('GreenEnergy Co.'),
('MegaRetail'),
('PharmaPlus'),
('QuickLogistics'),
('EdTech Global'),
('StyleHouse'),
('SmartHome Inc.'),
('FinTech Fusion'),
('DataVault'),
('AeroDynamics'),
('UrbanPlan'),
('DigitalForge'),
('EcoWare'),
('OceanFoods'),
('FastNet'),
('Printify'),
('NovaElectronics'),
('CoreFoods'),
('BrightLabs'),
('MedEquip'),
('FreshHarvest'),
('CyberSec Inc.'),
('SteelWorks'),
('BioWell');



INSERT INTO UserRelation (UserName, Email, RoleID, CompanyID) VALUES 
('Alice Admin', 'alice@techcorp.com', 1, 1),
('Bob Storekeeper', 'bob@techcorp.com', 2, 1),
('Clara Manager', 'clara@foodmasters.com', 3, 2),
('David Analyst', 'david@buildit.com', 4, 3),
('Eva Sales', 'eva@healthfirst.com', 5, 4),
('Frank HR', 'frank@automakers.com', 6, 5),
('Grace Accountant', 'grace@agrogrow.com', 7, 6),
('Henry IT', 'henry@greenenergy.com', 8, 7),
('Isla Engineer', 'isla@megaretail.com', 9, 8),
('Jack Security', 'jack@pharmaplus.com', 10, 9),
('Kelly Logistics', 'kelly@quicklogistics.com', 11, 10),
('Liam Procurement', 'liam@edtechglobal.com', 12, 11),
('Mona Quality', 'mona@stylehouse.com', 13, 12),
('Nina Technician', 'nina@smarthome.com', 14, 13),
('Owen Supervisor', 'owen@fintechfusion.com', 15, 14),
('Paula Ops', 'paula@datavault.com', 16, 15),
('Quentin Finance', 'quentin@aerodynamics.com', 17, 16),
('Rita Receptionist', 'rita@urbanplan.com', 18, 17),
('Sam Driver', 'sam@digitalforge.com', 19, 18),
('Tina Janitor', 'tina@ecoware.com', 20, 19),
('Uma Inventory', 'uma@oceanfoods.com', 21, 20),
('Victor Marketing', 'victor@fastnet.com', 22, 21),
('Wendy Designer', 'wendy@printify.com', 23, 22),
('Xander Consultant', 'xander@novaelectronics.com', 24, 23),
('Yara Support', 'yara@corefoods.com', 25, 24),
('Zack Legal', 'zack@brightlabs.com', 26, 25),
('Anna Trainer', 'anna@medequip.com', 27, 26),
('Brian Lead', 'brian@freshharvest.com', 28, 27),
('Celine Analyst', 'celine@cybersec.com', 29, 28),
('Derek Scientist', 'derek@steelworks.com', 30, 29);


INSERT INTO Warehouse (WarehouseName, WarehouseAddress, CompanyID) VALUES 
('Central Warehouse', '123 Main St', 1),
('Backup Warehouse', '456 Side St', 1),
('East Warehouse', '789 East Rd', 2),
('North Hub', '100 North Ave', 3),
('South Depot', '200 South Blvd', 4),
('West Storage', '300 West St', 5),
('Main Storage A', '111 Main Ave', 6),
('Main Storage B', '112 Main Ave', 6),
('Logistics Hub 1', '500 Logistics Way', 7),
('Logistics Hub 2', '501 Logistics Way', 7),
('Packing Center', '78 Pack Rd', 8),
('Frozen Storage', '88 Chill St', 9),
('Dry Goods Warehouse', '33 Dry St', 10),
('Distribution Center A', '900 Distribute Ln', 11),
('Distribution Center B', '901 Distribute Ln', 11),
('Fulfillment A', '10 Fulfill Way', 12),
('Fulfillment B', '11 Fulfill Way', 13),
('Central Unit', '700 Center St', 14),
('Reserve Storage', '888 Backup Rd', 15),
('Tech Storage', '123 Tech Park', 1),
('Warehouse 21', '21 Industrial Rd', 16),
('Warehouse 22', '22 Industrial Rd', 17),
('Warehouse 23', '23 Industrial Rd', 18),
('Warehouse 24', '24 Industrial Rd', 19),
('Warehouse 25', '25 Industrial Rd', 20),
('Depot Alpha', '1 Alpha Rd', 21),
('Depot Beta', '2 Beta Rd', 22),
('Depot Gamma', '3 Gamma Rd', 23),
('Depot Delta', '4 Delta Rd', 24),
('Depot Epsilon', '5 Epsilon Rd', 25);


INSERT INTO Supplier (SupplierName, ContactInfo) VALUES 
('ElectroSupply Ltd.', 'electro@suppliers.com'),
('FreshFood Inc.', 'contact@freshfood.com'),
('OfficeWorld', 'info@officeworld.com'),
('ChairMakers', 'sales@chairmakers.com'),
('GreenDairy', 'support@greendairy.com'),
('TechParts Co.', 'parts@techparts.com'),
('NoteCo', 'orders@noteco.com'),
('ToolMasters', 'contact@toolmasters.com'),
('BrightLights', 'help@brightlights.com'),
('FrozenDelights', 'frozen@delights.com'),
('CleanHands', 'support@cleanhands.com'),
('SmileCare', 'hello@smilecare.com'),
('GadgetKing', 'king@gadgets.com'),
('FarmCheese Ltd.', 'sales@farmcheese.com'),
('WoodWorks', 'info@woodworks.com'),
('InkSupply', 'orders@inksupply.com'),
('CoolDrinks', 'drinks@cool.com'),
('ToolForge', 'tools@forge.com'),
('DisplayWorld', 'support@displayworld.com'),
('FruitDelight', 'contact@fruitdelight.com'),
('SparkBeverages', 'info@sparkbev.com'),
('ForgeTools', 'support@forgetools.com'),
('DriveStore', 'drive@store.com'),
('CleanPlus', 'hello@cleanplus.com'),
('MedCare Ltd.', 'care@med.com'),
('BakersChoice', 'orders@bakers.com'),
('DairyFresh', 'fresh@dairy.com'),
('KeyTech', 'contact@keytech.com'),
('CoffeeSource', 'beans@coffeesource.com'),
('VisionTech', 'info@visiontech.com');


INSERT INTO SupplierProduct (SupplierID, ProductID, Price) VALUES 
(1, 1, 1200.00),
(2, 2, 0.75),
(1, 3, 25.00),
(3, 4, 85.00),
(5, 5, 1.10),
(6, 6, 2.50),
(7, 7, 1.00),
(8, 8, 18.00),
(9, 9, 3.50),
(10, 10, 5.00),
(11, 11, 2.75),
(12, 12, 1.95),
(13, 13, 400.00),
(14, 14, 2.80),
(15, 15, 150.00),
(16, 16, 0.90),
(17, 17, 0.85),
(18, 18, 10.00),
(19, 19, 200.00),
(5, 20, 0.80),
(21, 21, 0.65),
(22, 22, 7.50),
(23, 23, 10.00),
(24, 24, 3.25),
(25, 25, 5.00),
(26, 26, 1.50),
(27, 27, 2.00),
(28, 28, 45.00),
(29, 29, 12.00),
(30, 30, 18.90);


INSERT INTO Inventory (ProductID, WarehouseID, Quantity) VALUES 
(1, 1, 10),
(2, 2, 50),
(3, 1, 200),
(4, 3, 5),
(5, 4, 100),
(6, 5, 75),
(7, 6, 300),
(8, 7, 45),
(9, 8, 60),
(10, 9, 80),
(11, 10, 150),
(12, 11, 90),
(13, 12, 12),
(14, 13, 130),
(15, 14, 40),
(16, 15, 180),
(17, 16, 70),
(18, 17, 25),
(19, 18, 33),
(20, 19, 100),
(21, 20, 10),
(22, 21, 300),
(23, 22, 150),
(24, 23, 90),
(25, 24, 130),
(26, 25, 200),
(27, 26, 180),
(28, 27, 60),
(29, 28, 85),
(30, 29, 100);

INSERT INTO ProductMovement (ProductID, FromWarehouseID, ToWarehouseID, Quantity, MovementDate, PerformedBy) VALUES 
(2, 2, 1, 20, GETDATE(), 2),
(3, 1, 2, 50, GETDATE(), 1),
(5, 4, 3, 25, GETDATE(), 3),
(6, 5, 1, 10, GETDATE(), 4),
(9, 8, 1, 20, GETDATE(), 5),
(10, 9, 3, 30, GETDATE(), 6),
(11, 10, 4, 15, GETDATE(), 7),
(13, 12, 2, 5, GETDATE(), 8),
(14, 13, 5, 40, GETDATE(), 9),
(15, 14, 6, 10, GETDATE(), 10),
(16, 15, 7, 20, GETDATE(), 11),
(17, 16, 8, 35, GETDATE(), 12),
(18, 17, 9, 12, GETDATE(), 13),
(19, 18, 10, 8, GETDATE(), 14),
(20, 19, 11, 30, GETDATE(), 15),
(21, 20, 12, 6, GETDATE(), 16),
(22, 21, 13, 14, GETDATE(), 17),
(23, 22, 14, 25, GETDATE(), 18),
(24, 23, 15, 7, GETDATE(), 19),
(25, 24, 16, 13, GETDATE(), 20),
(26, 25, 17, 18, GETDATE(), 21),
(27, 26, 18, 20, GETDATE(), 22),
(28, 27, 19, 6, GETDATE(), 23),
(29, 28, 20, 15, GETDATE(), 24),
(30, 29, 21, 22, GETDATE(), 25),
(1, 1, 30, 5, GETDATE(), 1),
(4, 3, 5, 2, GETDATE(), 2),
(7, 6, 8, 10, GETDATE(), 3),
(8, 7, 9, 5, GETDATE(), 4),
(12, 11, 10, 18, GETDATE(), 5);

INSERT INTO ProductRelation (ProductName, ProductType, Brand, Characteristics, ShelfLifeDays) VALUES 
('Laptop Model X', 'Electronics', 'BrandA', '15-inch, 16GB RAM', 0),
('Yogurt Strawberry', 'Dairy', 'BrandB', 'Strawberry flavor, 150g', 14),
('Printer Ink', 'Supplies', 'BrandC', 'Black ink cartridge', 365),
('Office Chair', 'Furniture', 'BrandD', 'Ergonomic, black', 0),
('Milk 1L', 'Dairy', 'BrandE', 'Whole milk', 10),
('USB Cable', 'Electronics', 'BrandF', '1.5m, USB-C', 0),
('Notebook A5', 'Stationery', 'BrandG', '100 pages', 0),
('Screwdriver Set', 'Tools', 'BrandH', '5-piece set', 0),
('LED Bulb', 'Lighting', 'BrandI', '10W, Warm light', 730),
('Frozen Pizza', 'Frozen Food', 'BrandJ', 'Pepperoni', 180),
('Hand Sanitizer', 'Hygiene', 'BrandK', '500ml', 365),
('Toothpaste', 'Hygiene', 'BrandL', 'Mint, 150g', 730),
('Smartphone', 'Electronics', 'BrandM', '64GB, 6-inch', 0),
('Cheese Cheddar', 'Dairy', 'BrandN', '200g', 30),
('Table', 'Furniture', 'BrandO', 'Wooden, 1.5m', 0),
('Pen Pack', 'Stationery', 'BrandP', '10 pens', 0),
('Water Bottle', 'Beverages', 'BrandQ', '1.5L', 365),
('Juice Apple', 'Beverages', 'BrandR', '1L', 60),
('Wrench', 'Tools', 'BrandS', 'Adjustable', 0),
('Monitor 24"', 'Electronics', 'BrandT', '1080p, HDMI', 0),
('Yogurt Peach', 'Dairy', 'BrandB', 'Peach flavor, 150g', 14),
('Soda 330ml', 'Beverages', 'BrandU', 'Cola', 180),
('Hammer', 'Tools', 'BrandV', '16oz, Steel', 0),
('Flash Drive', 'Electronics', 'BrandW', '32GB USB 3.0', 0),
('Floor Cleaner', 'Cleaning', 'BrandX', '1L Lemon scent', 365),
('Face Mask', 'Hygiene', 'BrandY', 'Pack of 50', 1095),
('Bread Loaf', 'Bakery', 'BrandZ', 'Whole grain', 5),
('Butter', 'Dairy', 'BrandAA', '250g', 20),
('Keyboard', 'Electronics', 'BrandAB', 'Mechanical', 0),
('Coffee Beans', 'Beverages', 'BrandAC', '1kg, Arabica', 365);




INSERT INTO Forecast (ProductID, WarehouseID, ForecastDate, PredictedDemand, CreatedBy) VALUES 
(1, 1, '2025-06-01', 15, 3),
(2, 2, '2025-06-01', 100, 3),
(3, 1, '2025-06-05', 180, 2),
(4, 3, '2025-06-05', 7, 4),
(5, 4, '2025-06-06', 120, 5),
(6, 5, '2025-06-06', 60, 6),
(7, 6, '2025-06-07', 250, 7),
(8, 7, '2025-06-07', 30, 8),
(9, 8, '2025-06-08', 90, 9),
(10, 9, '2025-06-08', 70, 10),
(11, 10, '2025-06-09', 140, 11),
(12, 11, '2025-06-09', 75, 12),
(13, 12, '2025-06-10', 8, 13),
(14, 13, '2025-06-10', 100, 14),
(15, 14, '2025-06-11', 25, 15),
(16, 15, '2025-06-11', 150, 16),
(17, 16, '2025-06-12', 55, 17),
(18, 17, '2025-06-12', 30, 18),
(19, 18, '2025-06-13', 20, 19),
(20, 19, '2025-06-13', 90, 20),
(21, 20, '2025-06-14', 6, 21),
(22, 21, '2025-06-14', 260, 22),
(23, 22, '2025-06-15', 130, 23),
(24, 23, '2025-06-15', 80, 24),
(25, 24, '2025-06-16', 110, 25),
(26, 25, '2025-06-16', 190, 26),
(27, 26, '2025-06-17', 160, 27),
(28, 27, '2025-06-17', 55, 28),
(29, 28, '2025-06-18', 70, 29),
(30, 29, '2025-06-18', 95, 30);


INSERT INTO ReplenishmentRequest (ProductID, WarehouseID, Quantity, RequestDate, Status, CreatedBy) VALUES 
(2, 2, 80, GETDATE(), 'pending', 2),
(3, 1, 100, GETDATE(), 'ordered', 1),
(4, 3, 10, GETDATE(), 'pending', 3),
(5, 4, 150, GETDATE(), 'pending', 4),
(6, 5, 50, GETDATE(), 'delivered', 5),
(7, 6, 200, GETDATE(), 'ordered', 6),
(8, 7, 40, GETDATE(), 'pending', 7),
(9, 8, 75, GETDATE(), 'pending', 8),
(10, 9, 90, GETDATE(), 'ordered', 9),
(11, 10, 140, GETDATE(), 'pending', 10),
(12, 11, 80, GETDATE(), 'ordered', 11),
(13, 12, 6, GETDATE(), 'pending', 12),
(14, 13, 95, GETDATE(), 'pending', 13),
(15, 14, 20, GETDATE(), 'delivered', 14),
(16, 15, 160, GETDATE(), 'pending', 15),
(17, 16, 60, GETDATE(), 'delivered', 16),
(18, 17, 35, GETDATE(), 'pending', 17),
(19, 18, 25, GETDATE(), 'pending', 18),
(20, 19, 100, GETDATE(), 'pending', 19),
(21, 20, 15, GETDATE(), 'delivered', 20),
(22, 21, 280, GETDATE(), 'ordered', 21),
(23, 22, 170, GETDATE(), 'pending', 22),
(24, 23, 100, GETDATE(), 'pending', 23),
(25, 24, 140, GETDATE(), 'ordered', 24),
(26, 25, 220, GETDATE(), 'pending', 25),
(27, 26, 200, GETDATE(), 'pending', 26),
(28, 27, 70, GETDATE(), 'delivered', 27),
(29, 28, 90, GETDATE(), 'delivered', 28),
(30, 29, 130, GETDATE(), 'pending', 29);


DECLARE @CurrentUserID INT;

-- Setting CurrentUserID to UserID of Bob
SELECT @CurrentUserID = UserID
FROM UserRelation
WHERE Email = 'bob@techcorp.com';

-- Selects all warehouses belonging to company, to which user with CurrentUserID belongs
SELECT W.*
FROM Warehouse W
JOIN UserRelation U ON W.CompanyID = U.CompanyID
WHERE U.UserID = @CurrentUserID;


-- Changing product brand with shelf life of 14 days
UPDATE ProductRelation
SET Brand = 'NewBrand'
WHERE ProductID IN (
	SELECT ProductID
	FROM ProductRelation
	WHERE ShelfLifeDays > 0 AND ShelfLifeDays < 14
);

-- Automatically create replenishment request on low amount of products
INSERT INTO ReplenishmentRequest (ProductID, WarehouseID, Quantity, RequestDate, Status, CreatedBy)
SELECT 
    I.ProductID,
    I.WarehouseID,
    100 - I.Quantity, --100 products
    GETDATE(),
    'pending',
    @CurrentUserID
FROM Inventory I
WHERE I.Quantity < 20
  AND NOT EXISTS (
      SELECT 1 FROM ReplenishmentRequest R
      WHERE R.ProductID = I.ProductID AND R.WarehouseID = I.WarehouseID AND R.Status IN ('pending', 'ordered')
);

-- Selects product leftovers of company where user with CurrentUserID belongs
SELECT 
    W.WarehouseName,
    P.ProductName,
    I.Quantity,
    I.LastUpdated
FROM Inventory I
JOIN Warehouse W ON I.WarehouseID = W.WarehouseID
JOIN ProductRelation P ON I.ProductID = P.ProductID
WHERE I.WarehouseID IN (
    SELECT WarehouseID FROM Warehouse WHERE CompanyID = 
    (SELECT CompanyID FROM UserRelation WHERE UserID = @CurrentUserID)
);

-- Detecting products which amount is less than 20 on the warehouses. 
-- Also displaying recommended suppliers
SELECT 
    I.ProductID,
    P.ProductName,
    I.Quantity,
    SP.SupplierID,
    S.SupplierName,
    SP.Price
FROM Inventory I
JOIN ProductRelation P ON I.ProductID = P.ProductID
JOIN SupplierProduct SP ON P.ProductID = SP.ProductID
JOIN Supplier S ON SP.SupplierID = S.SupplierID
WHERE I.Quantity < 20;

-- Selecting critical products based on their shelf-life (less than 30 days)
SELECT 
    ProductID,
    ProductName,
    ShelfLifeDays
FROM ProductRelation
WHERE ShelfLifeDays < 30;


-- Print product categorization by type, brand and count on warehouses
SELECT 
    ProductType,
    Brand,
    COUNT(*) AS ProductCount
FROM ProductRelation
GROUP BY ProductType, Brand;

-- Forecast on different warehouses and products
SELECT 
    W.WarehouseName,
    P.ProductName,
    F.ForecastDate,
    F.PredictedDemand,
    U.UserName AS ForecastCreatedBy
FROM Forecast F
JOIN ProductRelation P ON F.ProductID = P.ProductID
JOIN Warehouse W ON F.WarehouseID = W.WarehouseID
JOIN UserRelation U ON F.CreatedBy = U.UserID
ORDER BY F.ForecastDate;

-- All suppliers and their products
SELECT 
    S.SupplierName,
    P.ProductName,
    SP.Price
FROM SupplierProduct SP
JOIN Supplier S ON SP.SupplierID = S.SupplierID
JOIN ProductRelation P ON SP.ProductID = P.ProductID
ORDER BY S.SupplierName;

-- Dropping data from tables
DELETE FROM ReplenishmentRequest;
DELETE FROM  Forecast;
DELETE FROM  ProductMovement;
DELETE FROM  Inventory;
DELETE FROM  SupplierProduct;
DELETE FROM  Supplier;
DELETE FROM  ProductRelation;
DELETE FROM  Warehouse;
DELETE FROM  UserRelation;
DELETE FROM  Company;
DELETE FROM  RoleRelation;

-- Deleting all tables in correct order
DROP TABLE IF EXISTS ReplenishmentRequest;
DROP TABLE IF EXISTS Forecast;
DROP TABLE IF EXISTS ProductMovement;
DROP TABLE IF EXISTS Inventory;
DROP TABLE IF EXISTS SupplierProduct;
DROP TABLE IF EXISTS ProductRelation;
DROP TABLE IF EXISTS Supplier;
DROP TABLE IF EXISTS Warehouse;
DROP TABLE IF EXISTS UserRelation;
DROP TABLE IF EXISTS Company;
DROP TABLE IF EXISTS RoleRelation;