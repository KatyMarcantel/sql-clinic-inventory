CREATE TABLE Supplies(
  Manufacturer VARCHAR(20),
  ItemNumber VARCHAR(20),
  ItemType VARCHAR(25),
  ItemName VARCHAR(255),
  ItemInv INT,
  UnitOfMeasure VARCHAR(2),
  ItemPrice DEC(5,2),
  ItemLocation VARCHAR(4)
  );
  
 INSERT into Supplies VALUES
 ('Sekisui Diagnostics','1173369','POC Test','Respiratory Test Kit OSOM® Ultra Plus Influenza A + B',15,'KT',97.50, 'CAB2'),
 ('Quidel','1229932','POC Test','Respiratory Test Kit Sofia® 2 SARS Antigen+',18,'KT',250.00,'CAB3'),
 ('Sekisui Diagnostics','548462','POC Test','Respiratory Test Kit OSOM® Strep A',3,'KT',36.00, 'CAB2'),
 ('Sekisui Diagnostics','1293541','POC Test','Respiratory Test Kit OSOM® (RSV)',4,'KT',159.00, 'CAB3'), 
 ('McKesson Brand','951314','POC Test','McKesson Consult™ Infectious Mononucleosis',2,'KT',62.60,'CAB3'), 
 ('McKesson Brand','474851','MISC','Surgical Prep Razor',5,'EA','0.23', 'CAB3'),
 ('McKesson Brand','1183985','MISC','ECG Resting Electrode McKesson Tab Connector',40,'PK',2.50, 'CAB3'), 
 ('McKesson Brand','1113578','POC Test','Hematology Reagent Microcuvette McKesson Consult®',1,'BX',70.51,'CAB3'), 
 ('Omnis Health','1125163','Device','Blood Glucose Meter Embrace®',2,'EA',2.34, 'CAB3');

SELECT * FROM Supplies
ORDER BY Manufacturer;

SELECT COUNT(DISTINCT Manufacturer) AS NumOfManufacturers
FROM Supplies;

SELECT Manufacturer, COUNT(ItemName) AS NumOfProducts
FROM Supplies
GROUP BY Manufacturer;

SELECT COUNT(ItemType) AS 'Point of Care Tests' from Supplies
WHERE ItemType = 'POC Test' AND Manufacturer != 'Quidel';
