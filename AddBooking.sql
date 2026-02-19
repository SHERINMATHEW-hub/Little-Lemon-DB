-- Drop the procedure if it exists
DROP PROCEDURE IF EXISTS AddBooking;

DELIMITER //

-- Create the procedure to add a new booking
CREATE PROCEDURE AddBooking(IN new_booking_id INT, IN new_customer_id INT, IN new_table_number INT, IN new_booking_date DATE)
BEGIN
    -- Insert the new booking record
    INSERT INTO Bookings (BookingID, CustomerID, TableNumber, BookingDate)
    VALUES (new_booking_id, new_customer_id, new_table_number, new_booking_date);
    
    -- Provide confirmation
    SELECT 'New booking added successfully.' AS 'Confirmation';
END //

DELIMITER ;
-- Add a new booking with some sample data (change values as needed)
CALL AddBooking(9, 3, 4, '2022-12-30');