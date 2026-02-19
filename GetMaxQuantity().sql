-- Select the database to use
USE littlelemondb;

-- First, DROP the procedure if it already exists to avoid an error
DROP PROCEDURE IF EXISTS GetMaxQuantity;

-- Now, change the delimiter to create the new procedure
DELIMITER //

CREATE PROCEDURE GetMaxQuantity()
BEGIN
	SELECT MAX(Quantity) AS 'Max Quantity in Order' 
	FROM Orders;
END //

-- Change the delimiter back to the default
DELIMITER ;
CALL GetMaxQuantity();