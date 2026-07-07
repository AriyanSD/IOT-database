DROP TRIGGER IF EXISTS OpenDoorsOnHighTemperature;

DELIMITER $$

CREATE TRIGGER OpenDoorsOnHighTemperature
AFTER UPDATE ON devicedata
FOR EACH ROW
BEGIN

    -- Check if the updated data is of type temperature and exceeds the 30
    IF NEW.DataType = 'Temperature' AND NEW.DataValue > 30 THEN
        -- Unlock all doors
        UPDATE devices
        SET Status = 'Unlocked'
        WHERE DeviceTypeID = (SELECT DeviceTypeID FROM devicetypes WHERE DeviceTypeName = 'DoorLock');
    END IF;
END$$

DELIMITER ;

 -- FUNCTION
DROP PROCEDURE IF EXISTS ManageSecurity;

DELIMITER $$

CREATE PROCEDURE ManageSecurity()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        -- Log the error into the error_logs table
        INSERT INTO error_logs (ErrorMessage) VALUES ('Error in ManageSecurity procedure.');
    END;

    -- Lock all doors
    UPDATE devices
    SET Status = 'Locked'
    WHERE DeviceTypeID = (SELECT DeviceTypeID FROM devicetypes WHERE DeviceTypeName = 'DoorLock');
    
    -- Turn off all lights
    UPDATE devices
    SET Status = 'Off'
    WHERE DeviceTypeID = (SELECT DeviceTypeID FROM devicetypes WHERE DeviceTypeName = 'LightBulb');

    -- Turn on all cameras
    UPDATE devices
    SET Status = 'On'
    WHERE DeviceTypeID = (SELECT DeviceTypeID FROM devicetypes WHERE DeviceTypeName = 'Camera');

END$$

DELIMITER ;


