CREATE TABLE Account (
accountID INT PRIMARY KEY,
username VARCHAR(20) UNIQUE,
paymentStatus  BOOLEAN,
subEndDate DATE
);
CREATE TABLE Player(
playerID INT PRIMARY KEY,
accountID INT UNIQUE,
playerName VARCHAR(50)
);
CREATE TABLE Team(
teamID INT PRIMARY KEY,
teamName VARCHAR(50)
);
CREATE TABLE Characters(
characterID INT PRIMARY KEY,
playerID INT UNIQUE,
characterName VARCHAR(50),
skillLevel INT
);
CREATE TABLE Error(
errorID INT PRIMARY KEY,
errorType VARCHAR(50),
errorMessage VARCHAR(50)
);
CREATE TABLE Item(
itemID INT PRIMARY KEY,
itemName VARCHAR(50)
);
CREATE TABLE Inventory (
inventoryID INT PRIMARY KEY,
characterID INT UNIQUE,
itemID INT ,
quantity INT
);
--inserting of Sample Data  
--Sample Data for Account
INSERT INTO Account(accountID, username, paymentStatus, subEndDate)
VALUES
(21,'Lebo','true',2024/09/06),
(78,'Ali','true',2023/10/14),
(91,'Omar','false',2020/01/28),
(28,'Khelan','true',2023/12/09);

--Sample data for Player 
INSERT INTO Player (playerID, accountID,playerName)
VALUES
(114, 21, 'Lebo_heng'),
(196, 78, 'Ali.baba'),
(079, 91, 'Omar_Momo'),
(094, 28, 'Khe_lan');

--Sample data for Team
INSERT INTO Team(teamID, teamName)
VALUES
(07,'Avengers'),
(19, 'Marvel'),
(16,'Suicide Squad'),
(12, 'Powerpuffs');

--Sample Data for Character
INSERT INTO Characters (characterID, playerID, characterName,skillLevel)
VALUES
(243, 114, 'Spider-man', 10),
(332, 196, 'Batman', 09),
(154, 079, 'Joker', 02),
(199, 094,'Bubbles', 10);

--Sample data for Error
INSERT INTO Error(errorID, errorType, errorMessage)
VALUES
(405,'Method not found','Please try again' ), 
(404,'Not found', 'User not found'),
(402, 'Payment Required', 'Please pay required amount'),
(208, 'Already Reported','The problem you are trying to report has already been reported and we are currently working on it');

--Sample data for Item  
INSERT INTO Item (itemID, itemName)
VALUES 
(10, 'Webs'),
(06, 'Knife'),
(07, 'Cards'),
(02, 'Potion');

--Sample data for Inventory
INSERT INTO Inventory(inventoryID, characterID, itemID, quantity)
VALUES 
(03,243,10, 06),
(06,332,06,04),
(08,154,07,02),
(01, 199,02,03 );

--Views
--view BlockedAccounts
CREATE VIEW vwBlockedAccounts AS
SELECT * FROM Account WHERE paymentStatus='false' ;

--view TopSkill
CREATE VIEW vwTopSkills AS
SELECT c.characterName, c.skillLevel, a.username
FROM Characters c
INNER JOIN Account a ON c.playerID = a.accountID
ORDER BY c.skillLevel DESC
LIMIT 20 ;

--view TopStackedItems
CREATE VIEW vwTopStackedItems AS
SELECT i.itemName, SUM(iv.quantity) as totalQuantity,
c.characterName
FROM Inventory iv
INNER JOIN Item i ON iv.itemID= i.itemID 
INNER JOIN Characters c ON iv.characterID= c.characterID
GROUP BY i.itemName, c.characterName
ORDER BY totalQuantity DESC
LIMIT 20;

--VIEW PopItems
CREATE VIEW vwPopItems AS
SELECT i.itemName, COUNT(DISTINCT iv. characterID) AS CharacterCount
FROM Inventory iv
INNER JOIN Item i ON iv.itemID=i.itemID
GROUP BY i.itemName
ORDER BY CharacterCount DESC
LIMIT 5;

--Stored procedures 
--spRegister
DELIMER//
CREATE PROCEDURE spRegister (IN username VARCHAR(50), IN paymentStatus  VARCHAR(50),IN subEndDate DATE)
BEGIN 
	INSERT INTO Account(username, paymentStatus, subEndDate) VALUES 
	(username, paymentStatus, subEndDate);
	END//
	DELIMER ;

--spAddtime
DELIMER//
CREATE PROCEDURE spAddTime(IN username VARCHAR(50), IN timeAdd INT)
BEGIN
	UPDATE Account SET paymentStatus= true WHERE username=username;
	--Add Time
END //
DELIMER;

--spAddItem
DELIMER// 
CREATE PROCEDURE spAddItem (IN characterName VARCHAR(50), IN itemName VARCHAR(50))
BEGIN 
	--Add Item to characters inventory
END //
DELIMER;

--spAddChar
DELIMER//
CREATE PROCEDURE spAddChar(IN username VARCHAR(50), IN characterName VARCHAR(50),IN Team VARCHAR(50),IN skillLevel INT)
BEGIN
	--Add character to account
END//
DELIMER;

spSendLetter 
DELIMER //
CREATE PROCEDURE spSendLetter (IN username VARCHAR(50), IN news VARCHAR)
BEGIN
	--Send Letter
END//
DELIMER;

--Triggers
--Trigger 1
DELIMER//
CREATE TRIGGER after_accounts_insert
AFTER INSERT ON Account
FOR EACH ROW 
BEGIN
	--Add 
END;
//
DELIMER;

--Trigger 2
DELIMER //
CREATE TRIGGER after_inventory_insert
AFTER INSERT ON Inventory
FOR EACH ROW 
BEGIN
	--ADD
END;
//
DELIMER;

--INDEXES
--Index 1
CREATE INDEX idx_username ON Account(username);

--Index 2
CREATE INDEX idx_accountID ON Characters(playerID);

--Index 3
CREATE INDEX idx_characterID ON Inventory(characterID);

--Index 4
CREATE INDEX idx_itemID ON Inventory(itemID);





                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
                                                                                                              