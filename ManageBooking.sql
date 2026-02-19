-- First, DROP the procedure if it already exists
DROP PROCEDURE IF EXISTS ManageBooking;

DELIMITER //

-- Create the procedure to check table availability
CREATE PROCEDURE ManageBooking(IN check_date DATE, IN table_no INT)
BEGIN
    DECLARE booking_status VARCHAR(100);
    
    IF EXISTS (SELECT 1 FROM Bookings WHERE BookingDate = check_date AND TableNumber = table_no) THEN
        SET booking_status = CONCAT('Table ', table_no, ' is already booked on ', check_date);
    ELSE
        SET booking_status = CONCAT('Table ', table_no, ' is available on ', check_date);
    END IF;
    
    SELECT booking_status AS 'Booking Status';
END //

DELIMITER ;
-- Test with a date and table that you KNOW is booked (e.g., from your data file)
CALL ManageBooking('2022-10-10', 5);

-- Test with a date and table that you think is available
CALL ManageBooking('2023-01-01', 1);