-- Light
SELECT * from devices  WHERE devices.DeviceTypeID=4
-- Lock
SELECT * from devices  WHERE devices.DeviceTypeID=3
-- Camera
SELECT * from devices  WHERE devices.DeviceTypeID=2
-- Tehrmostat
SELECT * from devices  WHERE devices.DeviceTypeID=1

-- ALL
SELECT * from devices  WHERE devices.DeviceTypeID=1 OR devices.DeviceTypeID=2 OR devices.DeviceTypeID=3 OR devices.DeviceTypeID=4 

-- Call the FUNCTION
CALL ManageSecurity();

-- Change the temperature to above 30 to make the trigger happend

UPDATE devicedata 
SET DataValue = 35 
WHERE DataID = 51 AND DataType = 'Temperature';
