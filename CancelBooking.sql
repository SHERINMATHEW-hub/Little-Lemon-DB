-- Drop the procedure if it exists
DROP PROCEDURE IF EXISTS CancelBooking;

DELIMITER //

-- Create the procedure to cancel (delete) an existing booking
CREATE PROCEDURE CancelBooking(IN booking_to_cancel_id INT)
BEGIN
    -- Delete the booking record with the specified booking ID
    DELETE FROM Bookings
    WHERE BookingID = booking_to_cancel_id;
    
    -- Provide confirmation
    SELECT CONCAT('Booking ', booking_to_cancel_id, ' cancelled successfully.') AS 'Confirmation';
END //

DELIMITER ;
-- Cancel the booking with ID 9
CALL CancelBooking(9);