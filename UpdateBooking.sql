-- Drop the procedure if it exists
DROP PROCEDURE IF EXISTS UpdateBooking;

DELIMITER //

-- Create the procedure to update an existing booking's date
CREATE PROCEDURE UpdateBooking(IN existing_booking_id INT, IN new_date DATE)
BEGIN
    -- Update the booking date for the specified booking ID
    UPDATE Bookings
    SET BookingDate = new_date
    WHERE BookingID = existing_booking_id;
    
    -- Provide confirmation
    SELECT CONCAT('Booking ', existing_booking_id, ' updated successfully.') AS 'Confirmation';
END //

DELIMITER ;
-- Update the date for Booking ID 9
CALL UpdateBooking(9, '2022-12-29');