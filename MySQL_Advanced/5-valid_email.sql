-- Creates a trigger that resets valid_email when the email has been changed

-- Drop the trigger if it already exists, so the script can be run twice safely
DROP TRIGGER IF EXISTS reset_valid_email_on_email_change;

-- Change the delimiter so the trigger body can contain ";"
DELIMITER $$

-- Create the trigger: before each update on users
CREATE TRIGGER reset_valid_email_on_email_change
BEFORE UPDATE ON users
FOR EACH ROW
BEGIN
    IF OLD.email <> NEW.email THEN
        SET NEW.valid_email = 0;
    END IF;
END$$

-- Restore the default delimiter
DELIMITER ;
