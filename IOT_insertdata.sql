-- Insert data into alerttypes
INSERT INTO `alerttypes` (`AlertTypeID`, `AlertTypeName`, `Description`) VALUES
(1, 'Overheat', 'Device is overheating'),
(2, 'LowBattery', 'Device battery is low'),
(3, 'Disconnected', 'Device has been disconnected');

-- Insert data into EnergyType
INSERT INTO `EnergyType` (`EnergyTypeID`, `TypeName`) VALUES
(1, 'Electricity'),
(2, 'Gas'),
(3, 'Water');

-- Insert data into devicetypes
INSERT INTO `devicetypes` (`DeviceTypeID`, `DeviceTypeName`) VALUES
(1, 'Thermostat'),
(2, 'Camera'),
(3, 'DoorLock');

-- Insert data into users
INSERT INTO `users` (`UserID`, `UserName`, `Email`, `Password`, `Address`) VALUES
(1, 'Alice', 'alice@example.com', 'password123', '123 Main St'),
(2, 'Bob', 'bob@example.com', 'password456', '456 Elm St'),
(3, 'Charlie', 'charlie@example.com', 'password789', '789 Oak St');

-- Insert data into devices
INSERT INTO `devices` (`DeviceID`, `DeviceName`, `DeviceTypeID`, `UserID`, `Location`, `Status`) VALUES
(1, 'LivingRoomThermostat', 1, 1, 'Living Room', 'Active'),
(2, 'FrontDoorCamera', 2, 2, 'Front Door', 'Active'),
(3, 'BackDoorLock', 3, 3, 'Back Door', 'Inactive');

-- Insert data into rooms
INSERT INTO `rooms` (`RoomID`, `RoomName`, `UserID`) VALUES
(1, 'Living Room', 1),
(2, 'Bedroom', 2),
(3, 'Kitchen', 3);

-- Insert data into deviceroommapping
INSERT INTO `deviceroommapping` (`MappingID`, `DeviceID`, `RoomID`) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3);

-- Insert data into devicedata
INSERT INTO `devicedata` (`DataID`, `DeviceID`, `Timestamp`, `DataValue`, `DataType`) VALUES
(1, 1, '2023-07-01 12:00:00', 22, 'Temperature'),
(2, 2, '2023-07-01 12:00:00', 80, 'BatteryLevel'),
(3, 3, '2023-07-01 12:00:00', 1, 'LockStatus');

-- Insert data into energyconsumption
INSERT INTO `energyconsumption` (`ConsumptionID`, `DeviceID`, `EnergyUsed`, `EnergyTypeID`) VALUES
(1, 1, 150.5, 1),
(2, 2, 200.0, 1),
(3, 3, 50.2, 1);

-- Insert data into schedules
INSERT INTO `schedules` (`ScheduleID`, `DeviceID`, `UserID`, `ScheduleTime`, `Action`) VALUES
(1, 1, 1, '2023-07-01 08:00:00', 'TurnOn'),
(2, 2, 2, '2023-07-01 18:00:00', 'TurnOff'),
(3, 3, 3, '2023-07-01 22:00:00', 'Lock');

-- Insert data into userpreferences
INSERT INTO `userpreferences` (`PreferenceID`, `UserID`, `PreferenceType`, `PreferenceValue`) VALUES
(1, 1, 'TemperatureUnit', 'Celsius'),
(2, 2, 'Notification', 'Email'),
(3, 3, 'Theme', 'Dark');

-- Insert data into alerts
INSERT INTO `alerts` (`AlertID`, `DeviceID`, `AlertTypeID`, `AlertMessage`, `Timestamp`) VALUES
(1, 1, 1, 'Device is overheating', '2023-07-01 12:00:00'),
(2, 2, 2, 'Device battery is low', '2023-07-01 12:00:00'),
(3, 3, 3, 'Device has been disconnected', '2023-07-01 12:00:00');


-- Insert additional data into alerttypes
INSERT INTO `alerttypes` (`AlertTypeID`, `AlertTypeName`, `Description`) VALUES
(4, 'MotionDetected', 'Motion detected by the device'),
(5, 'HighUsage', 'High energy usage detected');

-- Insert additional data into EnergyType
INSERT INTO `EnergyType` (`EnergyTypeID`, `TypeName`) VALUES
(4, 'Solar'),
(5, 'Wind');

-- Insert additional data into devicetypes
INSERT INTO `devicetypes` (`DeviceTypeID`, `DeviceTypeName`) VALUES
(4, 'LightBulb'),
(5, 'Speaker');

-- Insert additional data into users
INSERT INTO `users` (`UserID`, `UserName`, `Email`, `Password`, `Address`) VALUES
(4, 'David', 'david@example.com', 'password101', '101 Pine St'),
(5, 'Eva', 'eva@example.com', 'password202', '202 Maple St');

-- Insert additional data into devices
INSERT INTO `devices` (`DeviceID`, `DeviceName`, `DeviceTypeID`, `UserID`, `Location`, `Status`) VALUES
(4, 'BedroomLightBulb', 4, 4, 'Bedroom', 'Active'),
(5, 'LivingRoomSpeaker', 5, 5, 'Living Room', 'Active');

-- Insert additional data into rooms
INSERT INTO `rooms` (`RoomID`, `RoomName`, `UserID`) VALUES
(4, 'Bathroom', 4),
(5, 'Garage', 5);

-- Insert additional data into deviceroommapping
INSERT INTO `deviceroommapping` (`MappingID`, `DeviceID`, `RoomID`) VALUES
(4, 4, 4),
(5, 5, 5);

-- Insert additional data into devicedata
INSERT INTO `devicedata` (`DataID`, `DeviceID`, `Timestamp`, `DataValue`, `DataType`) VALUES
(4, 4, '2023-07-02 12:00:00', 75, 'Brightness'),
(5, 5, '2023-07-02 12:00:00', 50, 'Volume');

-- Insert additional data into energyconsumption
INSERT INTO `energyconsumption` (`ConsumptionID`, `DeviceID`, `EnergyUsed`, `EnergyTypeID`) VALUES
(4, 4, 30.3, 1),
(5, 5, 75.8, 1);

-- Insert additional data into schedules
INSERT INTO `schedules` (`ScheduleID`, `DeviceID`, `UserID`, `ScheduleTime`, `Action`) VALUES
(4, 4, 4, '2023-07-02 07:00:00', 'TurnOn'),
(5, 5, 5, '2023-07-02 22:00:00', 'TurnOff');

-- Insert additional data into userpreferences
INSERT INTO `userpreferences` (`PreferenceID`, `UserID`, `PreferenceType`, `PreferenceValue`) VALUES
(4, 4, 'Theme', 'Light'),
(5, 5, 'Notification', 'SMS');

-- Insert additional data into alerts
INSERT INTO `alerts` (`AlertID`, `DeviceID`, `AlertTypeID`, `AlertMessage`, `Timestamp`) VALUES
(4, 4, 4, 'Motion detected in the bedroom', '2023-07-02 12:00:00'),
(5, 5, 5, 'High energy usage detected in the living room', '2023-07-02 12:00:00');


-- Insert additional data into alerttypes
INSERT INTO `alerttypes` (`AlertTypeID`, `AlertTypeName`, `Description`) VALUES
(6, 'Offline', 'Device is offline'),
(7, 'FirmwareUpdate', 'New firmware update available'),
(8, 'BatteryReplaced', 'Battery has been replaced'),
(9, 'TamperAlert', 'Device tampering detected'),
(10, 'LowSignal', 'Low signal strength detected');

-- Insert additional data into EnergyType
INSERT INTO `EnergyType` (`EnergyTypeID`, `TypeName`) VALUES
(6, 'Nuclear'),
(7, 'Geothermal'),
(8, 'Hydroelectric'),
(9, 'Biomass'),
(10, 'Coal');

-- Insert additional data into devicetypes
INSERT INTO `devicetypes` (`DeviceTypeID`, `DeviceTypeName`) VALUES
(6, 'SmokeDetector'),
(7, 'AirConditioner'),
(8, 'Heater'),
(9, 'Fan'),
(10, 'Oven');

-- Insert additional data into users
INSERT INTO `users` (`UserID`, `UserName`, `Email`, `Password`, `Address`) VALUES
(6, 'Frank', 'frank@example.com', 'password303', '303 Cedar St'),
(7, 'Grace', 'grace@example.com', 'password404', '404 Birch St'),
(8, 'Hannah', 'hannah@example.com', 'password505', '505 Walnut St'),
(9, 'Ivy', 'ivy@example.com', 'password606', '606 Cherry St'),
(10, 'Jack', 'jack@example.com', 'password707', '707 Aspen St');

-- Insert additional data into devices
INSERT INTO `devices` (`DeviceID`, `DeviceName`, `DeviceTypeID`, `UserID`, `Location`, `Status`) VALUES
(6, 'OfficeSmokeDetector', 6, 6, 'Office', 'Active'),
(7, 'BedroomAirConditioner', 7, 7, 'Bedroom', 'Active'),
(8, 'LivingRoomHeater', 8, 8, 'Living Room', 'Inactive'),
(9, 'GarageFan', 9, 9, 'Garage', 'Active'),
(10, 'KitchenOven', 10, 10, 'Kitchen', 'Inactive');

-- Insert additional data into rooms
INSERT INTO `rooms` (`RoomID`, `RoomName`, `UserID`) VALUES
(6, 'Office', 6),
(7, 'Dining Room', 7),
(8, 'Basement', 8),
(9, 'Attic', 9),
(10, 'Porch', 10);

-- Insert additional data into deviceroommapping
INSERT INTO `deviceroommapping` (`MappingID`, `DeviceID`, `RoomID`) VALUES
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10);

-- Insert additional data into devicedata
INSERT INTO `devicedata` (`DataID`, `DeviceID`, `Timestamp`, `DataValue`, `DataType`) VALUES
(6, 6, '2023-07-03 12:00:00', 1, 'SmokeLevel'),
(7, 7, '2023-07-03 12:00:00', 18, 'Temperature'),
(8, 8, '2023-07-03 12:00:00', 1, 'HeaterStatus'),
(9, 9, '2023-07-03 12:00:00', 3, 'FanSpeed'),
(10, 10, '2023-07-03 12:00:00', 180, 'OvenTemperature');

-- Insert additional data into energyconsumption
INSERT INTO `energyconsumption` (`ConsumptionID`, `DeviceID`, `EnergyUsed`, `EnergyTypeID`) VALUES
(6, 6, 5.0, 1),
(7, 7, 250.0, 2),
(8, 8, 300.0, 1),
(9, 9, 100.0, 1),
(10, 10, 350.0, 1);

-- Insert additional data into schedules
INSERT INTO `schedules` (`ScheduleID`, `DeviceID`, `UserID`, `ScheduleTime`, `Action`) VALUES
(6, 6, 6, '2023-07-03 08:00:00', 'Test'),
(7, 7, 7, '2023-07-03 20:00:00', 'TurnOn'),
(8, 8, 8, '2023-07-03 22:00:00', 'TurnOff'),
(9, 9, 9, '2023-07-03 18:00:00', 'IncreaseSpeed'),
(10, 10, 10, '2023-07-03 12:00:00', 'Preheat');

-- Insert additional data into userpreferences
INSERT INTO `userpreferences` (`PreferenceID`, `UserID`, `PreferenceType`, `PreferenceValue`) VALUES
(6, 6, 'Alert', 'SMS'),
(7, 7, 'Language', 'French'),
(8, 8, 'TemperatureUnit', 'Fahrenheit'),
(9, 9, 'Theme', 'Dark'),
(10, 10, 'Notification', 'Push');

-- Insert additional data into alerts
INSERT INTO `alerts` (`AlertID`, `DeviceID`, `AlertTypeID`, `AlertMessage`, `Timestamp`) VALUES
(6, 6, 6, 'Office smoke detector is offline', '2023-07-03 12:00:00'),
(7, 7, 7, 'Firmware update available for Bedroom Air Conditioner', '2023-07-03 12:00:00'),
(8, 8, 8, 'Heater battery has been replaced', '2023-07-03 12:00:00'),
(9, 9, 9, 'Tamper alert for Garage Fan', '2023-07-03 12:00:00'),
(10, 10, 10, 'Low signal strength detected in Kitchen Oven', '2023-07-03 12:00:00');

-- Continue adding 20 more records for each table to reach 30 records

-- Insert additional data into alerttypes
INSERT INTO `alerttypes` (`AlertTypeID`, `AlertTypeName`, `Description`) VALUES
(11, 'WaterLeak', 'Water leak detected'),
(12, 'GasLeak', 'Gas leak detected'),
(13, 'TemperatureHigh', 'High temperature detected'),
(14, 'TemperatureLow', 'Low temperature detected'),
(15, 'DeviceError', 'Device error reported');

-- Insert additional data into EnergyType
INSERT INTO `EnergyType` (`EnergyTypeID`, `TypeName`) VALUES
(11, 'Peat'),
(12, 'Oil'),
(13, 'Natural Gas'),
(14, 'Shale Gas'),
(15, 'Biofuel');

-- Insert additional data into devicetypes
INSERT INTO `devicetypes` (`DeviceTypeID`, `DeviceTypeName`) VALUES
(11, 'Refrigerator'),
(12, 'WashingMachine'),
(13, 'Dryer'),
(14, 'Microwave'),
(15, 'Dishwasher');

-- Insert additional data into users
INSERT INTO `users` (`UserID`, `UserName`, `Email`, `Password`, `Address`) VALUES
(11, 'Karen', 'karen@example.com', 'password808', '808 Fir St'),
(12, 'Larry', 'larry@example.com', 'password909', '909 Poplar St'),
(13, 'Mia', 'mia@example.com', 'password1010', '1010 Sycamore St'),
(14, 'Nina', 'nina@example.com', 'password1111', '1111 Alder St'),
(15, 'Oscar', 'oscar@example.com', 'password1212', '1212 Spruce St');

-- Insert additional data into devices
INSERT INTO `devices` (`DeviceID`, `DeviceName`, `DeviceTypeID`, `UserID`, `Location`, `Status`) VALUES
(11, 'KitchenRefrigerator', 11, 11, 'Kitchen', 'Active'),
(12, 'LaundryWashingMachine', 12, 12, 'Laundry', 'Active'),
(13, 'LaundryDryer', 13, 13, 'Laundry', 'Inactive'),
(14, 'KitchenMicrowave', 14, 14, 'Kitchen', 'Active'),
(15, 'KitchenDishwasher', 15, 15, 'Kitchen', 'Inactive');

-- Insert additional data into rooms
INSERT INTO `rooms` (`RoomID`, `RoomName`, `UserID`) VALUES
(11, 'Laundry', 11),
(12, 'Pantry', 12),
(13, 'Workshop', 13),
(14, 'Library', 14),
(15, 'HomeGym', 15);

-- Insert additional data into deviceroommapping
INSERT INTO `deviceroommapping` (`MappingID`, `DeviceID`, `RoomID`) VALUES
(11, 11, 11),
(12, 12, 12),
(13, 13, 13),
(14, 14, 14),
(15, 15, 15);

-- Insert additional data into devicedata
INSERT INTO `devicedata` (`DataID`, `DeviceID`, `Timestamp`, `DataValue`, `DataType`) VALUES
(11, 11, '2023-07-04 12:00:00', 4, 'Temperature'),
(12, 12, '2023-07-04 12:00:00', 2, 'CycleStatus'),
(13, 13, '2023-07-04 12:00:00', 1, 'DryerStatus'),
(14, 14, '2023-07-04 12:00:00', 1000, 'MicrowavePower'),
(15, 15, '2023-07-04 12:00:00', 3, 'DishwasherCycle');

-- Insert additional data into energyconsumption
INSERT INTO `energyconsumption` (`ConsumptionID`, `DeviceID`, `EnergyUsed`, `EnergyTypeID`) VALUES
(11, 11, 400.0, 1),
(12, 12, 350.0, 1),
(13, 13, 300.0, 1),
(14, 14, 250.0, 1),
(15, 15, 500.0, 1);

-- Insert additional data into schedules
INSERT INTO `schedules` (`ScheduleID`, `DeviceID`, `UserID`, `ScheduleTime`, `Action`) VALUES
(11, 11, 11, '2023-07-04 08:00:00', 'Defrost'),
(12, 12, 12, '2023-07-04 09:00:00', 'StartCycle'),
(13, 13, 13, '2023-07-04 10:00:00', 'StopCycle'),
(14, 14, 14, '2023-07-04 11:00:00', 'Preheat'),
(15, 15, 15, '2023-07-04 12:00:00', 'Rinse');

-- Insert additional data into userpreferences
INSERT INTO `userpreferences` (`PreferenceID`, `UserID`, `PreferenceType`, `PreferenceValue`) VALUES
(11, 11, 'EnergySavingMode', 'Enabled'),
(12, 12, 'WaterUsageAlert', 'On'),
(13, 13, 'CycleReminder', 'Weekly'),
(14, 14, 'Language', 'Spanish'),
(15, 15, 'TemperatureUnit', 'Kelvin');

-- Insert additional data into alerts
INSERT INTO `alerts` (`AlertID`, `DeviceID`, `AlertTypeID`, `AlertMessage`, `Timestamp`) VALUES
(11, 11, 11, 'Water leak detected in kitchen', '2023-07-04 12:00:00'),
(12, 12, 12, 'Gas leak detected in laundry', '2023-07-04 12:00:00'),
(13, 13, 13, 'High temperature detected in laundry', '2023-07-04 12:00:00'),
(14, 14, 14, 'Low temperature detected in kitchen', '2023-07-04 12:00:00'),
(15, 15, 15, 'Device error reported in kitchen', '2023-07-04 12:00:00');

-- Final 10 additional data for each table to reach a total of 30

-- Insert additional data into alerttypes
INSERT INTO `alerttypes` (`AlertTypeID`, `AlertTypeName`, `Description`) VALUES
(16, 'SystemRestart', 'System restart required'),
(17, 'MaintenanceDue', 'Maintenance due'),
(18, 'HighHumidity', 'High humidity detected'),
(19, 'LowHumidity', 'Low humidity detected'),
(20, 'SensorError', 'Sensor error detected');

-- Insert additional data into EnergyType
INSERT INTO `EnergyType` (`EnergyTypeID`, `TypeName`) VALUES
(16, 'Ethanol'),
(17, 'LPG'),
(18, 'Compressed Natural Gas'),
(19, 'Propane'),
(20, 'Butane');

-- Insert additional data into devicetypes
INSERT INTO `devicetypes` (`DeviceTypeID`, `DeviceTypeName`) VALUES
(16, 'Toaster'),
(17, 'Blender'),
(18, 'Vacuum'),
(19, 'Mixer'),
(20, 'Dehumidifier');

-- Insert additional data into users
INSERT INTO `users` (`UserID`, `UserName`, `Email`, `Password`, `Address`) VALUES
(16, 'Paul', 'paul@example.com', 'password1313', '1313 Redwood St'),
(17, 'Quincy', 'quincy@example.com', 'password1414', '1414 Magnolia St'),
(18, 'Rita', 'rita@example.com', 'password1515', '1515 Hickory St'),
(19, 'Sam', 'sam@example.com', 'password1616', '1616 Cypress St'),
(20, 'Tina', 'tina@example.com', 'password1717', '1717 Palm St');

-- Insert additional data into devices
INSERT INTO `devices` (`DeviceID`, `DeviceName`, `DeviceTypeID`, `UserID`, `Location`, `Status`) VALUES
(16, 'KitchenToaster', 16, 16, 'Kitchen', 'Active'),
(17, 'KitchenBlender', 17, 17, 'Kitchen', 'Active'),
(18, 'LivingRoomVacuum', 18, 18, 'Living Room', 'Inactive'),
(19, 'KitchenMixer', 19, 19, 'Kitchen', 'Active'),
(20, 'BasementDehumidifier', 20, 20, 'Basement', 'Inactive');

-- Insert additional data into rooms
INSERT INTO `rooms` (`RoomID`, `RoomName`, `UserID`) VALUES
(16, 'Hallway', 16),
(17, 'Study', 17),
(18, 'Closet', 18),
(19, 'Patio', 19),
(20, 'Deck', 20);

-- Insert additional data into deviceroommapping
INSERT INTO `deviceroommapping` (`MappingID`, `DeviceID`, `RoomID`) VALUES
(16, 16, 16),
(17, 17, 17),
(18, 18, 18),
(19, 19, 19),
(20, 20, 20);

-- Insert additional data into devicedata
INSERT INTO `devicedata` (`DataID`, `DeviceID`, `Timestamp`, `DataValue`, `DataType`) VALUES
(16, 16, '2023-07-05 12:00:00', 2, 'ToastingLevel'),
(17, 17, '2023-07-05 12:00:00', 5, 'Speed'),
(18, 18, '2023-07-05 12:00:00', 1, 'VacuumStatus'),
(19, 19, '2023-07-05 12:00:00', 3, 'MixerSpeed'),
(20, 20, '2023-07-05 12:00:00', 40, 'HumidityLevel');

-- Insert additional data into energyconsumption
INSERT INTO `energyconsumption` (`ConsumptionID`, `DeviceID`, `EnergyUsed`, `EnergyTypeID`) VALUES
(16, 16, 20.0, 1),
(17, 17, 50.0, 1),
(18, 18, 150.0, 1),
(19, 19, 75.0, 1),
(20, 20, 200.0, 1);

-- Insert additional data into schedules
INSERT INTO `schedules` (`ScheduleID`, `DeviceID`, `UserID`, `ScheduleTime`, `Action`) VALUES
(16, 16, 16, '2023-07-05 08:00:00', 'Toast'),
(17, 17, 17, '2023-07-05 09:00:00', 'Blend'),
(18, 18, 18, '2023-07-05 10:00:00', 'Clean'),
(19, 19, 19, '2023-07-05 11:00:00', 'Mix'),
(20, 20, 20, '2023-07-05 12:00:00', 'Dehumidify');

-- Insert additional data into userpreferences
INSERT INTO `userpreferences` (`PreferenceID`, `UserID`, `PreferenceType`, `PreferenceValue`) VALUES
(16, 16, 'Notification', 'Email'),
(17, 17, 'Language', 'German'),
(18, 18, 'TemperatureUnit', 'Celsius'),
(19, 19, 'Theme', 'Dark'),
(20, 20, 'Alert', 'Push');

-- Insert additional data into alerts
INSERT INTO `alerts` (`AlertID`, `DeviceID`, `AlertTypeID`, `AlertMessage`, `Timestamp`) VALUES
(16, 16, 16, 'System restart required for kitchen toaster', '2023-07-05 12:00:00'),
(17, 17, 17, 'Maintenance due for kitchen blender', '2023-07-05 12:00:00'),
(18, 18, 18, 'High humidity detected in living room', '2023-07-05 12:00:00'),
(19, 19, 19, 'Low humidity detected in kitchen', '2023-07-05 12:00:00'),
(20, 20, 20, 'Sensor error detected in basement dehumidifier', '2023-07-05 12:00:00');

-- additional 3


-- Insert additional data into alerttypes
INSERT INTO `alerttypes` (`AlertTypeID`, `AlertTypeName`, `Description`) VALUES
(21, 'LowLight', 'Low light detected'),
(22, 'HighLight', 'High light detected'),
(23, 'MotionStopped', 'Motion stopped detected'),
(24, 'LowSound', 'Low sound detected'),
(25, 'HighSound', 'High sound detected'),
(26, 'ConnectionLost', 'Connection lost with device'),
(27, 'ConnectionRestored', 'Connection restored with device'),
(28, 'BatteryCritical', 'Battery critical level'),
(29, 'DeviceShutDown', 'Device shut down'),
(30, 'DeviceRestarted', 'Device restarted');

-- Insert additional data into EnergyType
INSERT INTO `EnergyType` (`EnergyTypeID`, `TypeName`) VALUES
(21, 'Electric Vehicle'),
(22, 'Thermal'),
(23, 'Tidal'),
(24, 'Wave'),
(25, 'Geothermal'),
(26, 'Nuclear Fusion'),
(27, 'Hydrogen'),
(28, 'Kinetic'),
(29, 'Elastic'),
(30, 'Gravitational');

-- Insert additional data into devicetypes
INSERT INTO `devicetypes` (`DeviceTypeID`, `DeviceTypeName`) VALUES
(21, 'ElectricCar'),
(22, 'SolarPanel'),
(23, 'WindTurbine'),
(24, 'BatteryStorage'),
(25, 'Generator'),
(26, 'SmartPlug'),
(27, 'WaterHeater'),
(28, 'CeilingFan'),
(29, 'GarageDoorOpener'),
(30, 'WindowBlindController');

-- Insert additional data into users
INSERT INTO `users` (`UserID`, `UserName`, `Email`, `Password`, `Address`) VALUES
(21, 'Uma', 'uma@example.com', 'password1818', '1818 Peach St'),
(22, 'Victor', 'victor@example.com', 'password1919', '1919 Lime St'),
(23, 'Wendy', 'wendy@example.com', 'password2020', '2020 Plum St'),
(24, 'Xander', 'xander@example.com', 'password2121', '2121 Pear St'),
(25, 'Yara', 'yara@example.com', 'password2222', '2222 Olive St'),
(26, 'Zane', 'zane@example.com', 'password2323', '2323 Fig St'),
(27, 'Abel', 'abel@example.com', 'password2424', '2424 Date St'),
(28, 'Bella', 'bella@example.com', 'password2525', '2525 Apricot St'),
(29, 'Cody', 'cody@example.com', 'password2626', '2626 Pecan St'),
(30, 'Daisy', 'daisy@example.com', 'password2727', '2727 Walnut St');

-- Insert additional data into devices
INSERT INTO `devices` (`DeviceID`, `DeviceName`, `DeviceTypeID`, `UserID`, `Location`, `Status`) VALUES
(21, 'GarageElectricCar', 21, 21, 'Garage', 'Active'),
(22, 'RooftopSolarPanel', 22, 22, 'Rooftop', 'Active'),
(23, 'BackyardWindTurbine', 23, 23, 'Backyard', 'Active'),
(24, 'BasementBatteryStorage', 24, 24, 'Basement', 'Inactive'),
(25, 'GardenGenerator', 25, 25, 'Garden', 'Inactive'),
(26, 'LivingRoomSmartPlug', 26, 26, 'Living Room', 'Active'),
(27, 'BathroomWaterHeater', 27, 27, 'Bathroom', 'Active'),
(28, 'BedroomCeilingFan', 28, 28, 'Bedroom', 'Active'),
(29, 'GarageDoorOpener', 29, 29, 'Garage', 'Inactive'),
(30, 'LivingRoomWindowBlindController', 30, 30, 'Living Room', 'Active');

-- Insert additional data into rooms
INSERT INTO `rooms` (`RoomID`, `RoomName`, `UserID`) VALUES
(21, 'Garage', 21),
(22, 'Rooftop', 22),
(23, 'Backyard', 23),
(24, 'Basement', 24),
(25, 'Garden', 25),
(26, 'Living Room', 26),
(27, 'Bathroom', 27),
(28, 'Bedroom', 28),
(29, 'Garage', 29),
(30, 'Living Room', 30);

-- Insert additional data into deviceroommapping
INSERT INTO `deviceroommapping` (`MappingID`, `DeviceID`, `RoomID`) VALUES
(21, 21, 21),
(22, 22, 22),
(23, 23, 23),
(24, 24, 24),
(25, 25, 25),
(26, 26, 26),
(27, 27, 27),
(28, 28, 28),
(29, 29, 29),
(30, 30, 30);

-- Insert additional data into devicedata
INSERT INTO `devicedata` (`DataID`, `DeviceID`, `Timestamp`, `DataValue`, `DataType`) VALUES
(21, 21, '2023-07-06 12:00:00', 80, 'ChargeLevel'),
(22, 22, '2023-07-06 12:00:00', 300, 'PowerOutput'),
(23, 23, '2023-07-06 12:00:00', 200, 'PowerOutput'),
(24, 24, '2023-07-06 12:00:00', 150, 'StorageCapacity'),
(25, 25, '2023-07-06 12:00:00', 500, 'PowerOutput'),
(26, 26, '2023-07-06 12:00:00', 1, 'PlugStatus'),
(27, 27, '2023-07-06 12:00:00', 60, 'WaterTemperature'),
(28, 28, '2023-07-06 12:00:00', 3, 'FanSpeed'),
(29, 29, '2023-07-06 12:00:00', 1, 'DoorStatus'),
(30, 30, '2023-07-06 12:00:00', 50, 'BlindPosition');

-- Insert additional data into energyconsumption
INSERT INTO `energyconsumption` (`ConsumptionID`, `DeviceID`, `EnergyUsed`, `EnergyTypeID`) VALUES
(21, 21, 100.0, 21),
(22, 22, 500.0, 22),
(23, 23, 400.0, 23),
(24, 24, 200.0, 24),
(25, 25, 600.0, 25),
(26, 26, 50.0, 26),
(27, 27, 150.0, 27),
(28, 28, 30.0, 28),
(29, 29, 80.0, 29),
(30, 30, 70.0, 30);

-- Insert additional data into schedules
INSERT INTO `schedules` (`ScheduleID`, `DeviceID`, `UserID`, `ScheduleTime`, `Action`) VALUES
(21, 21, 21, '2023-07-06 08:00:00', 'StartCharging'),
(22, 22, 22, '2023-07-06 09:00:00', 'GeneratePower'),
(23, 23, 23, '2023-07-06 10:00:00', 'GeneratePower'),
(24, 24, 24, '2023-07-06 11:00:00', 'StorePower'),
(25, 25, 25, '2023-07-06 12:00:00', 'GeneratePower'),
(26, 26, 26, '2023-07-06 13:00:00', 'TurnOn'),
(27, 27, 27, '2023-07-06 14:00:00', 'HeatWater'),
(28, 28, 28, '2023-07-06 15:00:00', 'IncreaseSpeed'),
(29, 29, 29, '2023-07-06 16:00:00', 'OpenDoor'),
(30, 30, 30, '2023-07-06 17:00:00', 'AdjustBlinds');

-- Insert additional data into userpreferences
INSERT INTO `userpreferences` (`PreferenceID`, `UserID`, `PreferenceType`, `PreferenceValue`) VALUES
(21, 21, 'ChargingMode', 'Fast'),
(22, 22, 'PowerOutputAlert', 'On'),
(23, 23, 'PowerGenerationAlert', 'On'),
(24, 24, 'StorageAlert', 'On'),
(25, 25, 'MaintenanceAlert', 'Monthly'),
(26, 26, 'EnergySavingMode', 'Enabled'),
(27, 27, 'TemperatureUnit', 'Fahrenheit'),
(28, 28, 'FanSpeed', 'Auto'),
(29, 29, 'DoorAlert', 'On'),
(30, 30, 'BlindPosition', '50%');

-- Insert additional data into alerts
INSERT INTO `alerts` (`AlertID`, `DeviceID`, `AlertTypeID`, `AlertMessage`, `Timestamp`) VALUES
(21, 21, 21, 'Low light detected in garage', '2023-07-06 12:00:00'),
(22, 22, 22, 'High light detected on rooftop', '2023-07-06 12:00:00'),
(23, 23, 23, 'Motion stopped detected in backyard', '2023-07-06 12:00:00'),
(24, 24, 24, 'Low sound detected in basement', '2023-07-06 12:00:00'),
(25, 25, 25, 'High sound detected in garden', '2023-07-06 12:00:00'),
(26, 26, 26, 'Connection lost with living room smart plug', '2023-07-06 12:00:00'),
(27, 27, 27, 'Connection restored with bathroom water heater', '2023-07-06 12:00:00'),
(28, 28, 28, 'Battery critical level in bedroom ceiling fan', '2023-07-06 12:00:00'),
(29, 29, 29, 'Device shut down in garage door opener', '2023-07-06 12:00:00'),
(30, 30, 30, 'Device restarted in living room window blind controller', '2023-07-06 12:00:00');

-- dummy

INSERT INTO `alerttypes` (`AlertTypeID`, `AlertTypeName`, `Description`) VALUES
(31, 'TestAlert1', 'This is a test alert 1'),
(32, 'TestAlert2', 'This is a test alert 2'),
(33, 'TestAlert3', 'This is a test alert 3'),
(34, 'TestAlert4', 'This is a test alert 4'),
(35, 'TestAlert5', 'This is a test alert 5'),
(36, 'TestAlert6', 'This is a test alert 6'),
(37, 'TestAlert7', 'This is a test alert 7'),
(38, 'TestAlert8', 'This is a test alert 8'),
(39, 'TestAlert9', 'This is a test alert 9'),
(40, 'TestAlert10', 'This is a test alert 10'),
(41, 'TestAlert11', 'This is a test alert 11'),
(42, 'TestAlert12', 'This is a test alert 12'),
(43, 'TestAlert13', 'This is a test alert 13'),
(44, 'TestAlert14', 'This is a test alert 14'),
(45, 'TestAlert15', 'This is a test alert 15'),
(46, 'TestAlert16', 'This is a test alert 16'),
(47, 'TestAlert17', 'This is a test alert 17'),
(48, 'TestAlert18', 'This is a test alert 18'),
(49, 'TestAlert19', 'This is a test alert 19'),
(50, 'TestAlert20', 'This is a test alert 20');

INSERT INTO `EnergyType` (`EnergyTypeID`, `TypeName`) VALUES
(31, 'TestEnergy1'),
(32, 'TestEnergy2'),
(33, 'TestEnergy3'),
(34, 'TestEnergy4'),
(35, 'TestEnergy5'),
(36, 'TestEnergy6'),
(37, 'TestEnergy7'),
(38, 'TestEnergy8'),
(39, 'TestEnergy9'),
(40, 'TestEnergy10'),
(41, 'TestEnergy11'),
(42, 'TestEnergy12'),
(43, 'TestEnergy13'),
(44, 'TestEnergy14'),
(45, 'TestEnergy15'),
(46, 'TestEnergy16'),
(47, 'TestEnergy17'),
(48, 'TestEnergy18'),
(49, 'TestEnergy19'),
(50, 'TestEnergy20');

INSERT INTO `devicetypes` (`DeviceTypeID`, `DeviceTypeName`) VALUES
(31, 'TestDeviceType1'),
(32, 'TestDeviceType2'),
(33, 'TestDeviceType3'),
(34, 'TestDeviceType4'),
(35, 'TestDeviceType5'),
(36, 'TestDeviceType6'),
(37, 'TestDeviceType7'),
(38, 'TestDeviceType8'),
(39, 'TestDeviceType9'),
(40, 'TestDeviceType10'),
(41, 'TestDeviceType11'),
(42, 'TestDeviceType12'),
(43, 'TestDeviceType13'),
(44, 'TestDeviceType14'),
(45, 'TestDeviceType15'),
(46, 'TestDeviceType16'),
(47, 'TestDeviceType17'),
(48, 'TestDeviceType18'),
(49, 'TestDeviceType19'),
(50, 'TestDeviceType20');

INSERT INTO `users` (`UserID`, `UserName`, `Email`, `Password`, `Address`) VALUES
(31, 'TestUser1', 'testuser1@example.com', 'password1', '1 Random St'),
(32, 'TestUser2', 'testuser2@example.com', 'password2', '2 Random St'),
(33, 'TestUser3', 'testuser3@example.com', 'password3', '3 Random St'),
(34, 'TestUser4', 'testuser4@example.com', 'password4', '4 Random St'),
(35, 'TestUser5', 'testuser5@example.com', 'password5', '5 Random St'),
(36, 'TestUser6', 'testuser6@example.com', 'password6', '6 Random St'),
(37, 'TestUser7', 'testuser7@example.com', 'password7', '7 Random St'),
(38, 'TestUser8', 'testuser8@example.com', 'password8', '8 Random St'),
(39, 'TestUser9', 'testuser9@example.com', 'password9', '9 Random St'),
(40, 'TestUser10', 'testuser10@example.com', 'password10', '10 Random St'),
(41, 'TestUser11', 'testuser11@example.com', 'password11', '11 Random St'),
(42, 'TestUser12', 'testuser12@example.com', 'password12', '12 Random St'),
(43, 'TestUser13', 'testuser13@example.com', 'password13', '13 Random St'),
(44, 'TestUser14', 'testuser14@example.com', 'password14', '14 Random St'),
(45, 'TestUser15', 'testuser15@example.com', 'password15', '15 Random St'),
(46, 'TestUser16', 'testuser16@example.com', 'password16', '16 Random St'),
(47, 'TestUser17', 'testuser17@example.com', 'password17', '17 Random St'),
(48, 'TestUser18', 'testuser18@example.com', 'password18', '18 Random St'),
(49, 'TestUser19', 'testuser19@example.com', 'password19', '19 Random St'),
(50, 'TestUser20', 'testuser20@example.com', 'password20', '20 Random St');

INSERT INTO `devices` (`DeviceID`, `DeviceName`, `DeviceTypeID`, `UserID`, `Location`, `Status`) VALUES
(31, 'TestDevice1', 31, 31, 'Test Location 1', 'Active'),
(32, 'TestDevice2', 32, 32, 'Test Location 2', 'Inactive'),
(33, 'TestDevice3', 33, 33, 'Test Location 3', 'Active'),
(34, 'TestDevice4', 34, 34, 'Test Location 4', 'Inactive'),
(35, 'TestDevice5', 35, 35, 'Test Location 5', 'Active'),
(36, 'TestDevice6', 36, 36, 'Test Location 6', 'Inactive'),
(37, 'TestDevice7', 37, 37, 'Test Location 7', 'Active'),
(38, 'TestDevice8', 38, 38, 'Test Location 8', 'Inactive'),
(39, 'TestDevice9', 39, 39, 'Test Location 9', 'Active'),
(40, 'TestDevice10', 40, 40, 'Test Location 10', 'Inactive'),
(41, 'TestDevice11', 41, 41, 'Test Location 11', 'Active'),
(42, 'TestDevice12', 42, 42, 'Test Location 12', 'Inactive'),
(43, 'TestDevice13', 43, 43, 'Test Location 13', 'Active'),
(44, 'TestDevice14', 44, 44, 'Test Location 14', 'Inactive'),
(45, 'TestDevice15', 45, 45, 'Test Location 15', 'Active'),
(46, 'TestDevice16', 46, 46, 'Test Location 16', 'Inactive'),
(47, 'TestDevice17', 47, 47, 'Test Location 17', 'Active'),
(48, 'TestDevice18', 48, 48, 'Test Location 18', 'Inactive'),
(49, 'TestDevice19', 49, 49, 'Test Location 19', 'Active'),
(50, 'TestDevice20', 50, 50, 'Test Location 20', 'Inactive');

INSERT INTO `rooms` (`RoomID`, `RoomName`, `UserID`) VALUES
(31, 'TestRoom1', 31),
(32, 'TestRoom2', 32),
(33, 'TestRoom3', 33),
(34, 'TestRoom4', 34),
(35, 'TestRoom5', 35),
(36, 'TestRoom6', 36),
(37, 'TestRoom7', 37),
(38, 'TestRoom8', 38),
(39, 'TestRoom9', 39),
(40, 'TestRoom10', 40),
(41, 'TestRoom11', 41),
(42, 'TestRoom12', 42),
(43, 'TestRoom13', 43),
(44, 'TestRoom14', 44),
(45, 'TestRoom15', 45),
(46, 'TestRoom16', 46),
(47, 'TestRoom17', 47),
(48, 'TestRoom18', 48),
(49, 'TestRoom19', 49),
(50, 'TestRoom20', 50);

INSERT INTO `deviceroommapping` (`MappingID`, `DeviceID`, `RoomID`) VALUES
(31, 31, 31),
(32, 32, 32),
(33, 33, 33),
(34, 34, 34),
(35, 35, 35),
(36, 36, 36),
(37, 37, 37),
(38, 38, 38),
(39, 39, 39),
(40, 40, 40),
(41, 41, 41),
(42, 42, 42),
(43, 43, 43),
(44, 44, 44),
(45, 45, 45),
(46, 46, 46),
(47, 47, 47),
(48, 48, 48),
(49, 49, 49),
(50, 50, 50);

INSERT INTO `devicedata` (`DataID`, `DeviceID`, `Timestamp`, `DataValue`, `DataType`) VALUES
(31, 31, '2023-07-07 12:00:00', 100, 'TestType1'),
(32, 32, '2023-07-07 12:00:00', 200, 'TestType2'),
(33, 33, '2023-07-07 12:00:00', 300, 'TestType3'),
(34, 34, '2023-07-07 12:00:00', 400, 'TestType4'),
(35, 35, '2023-07-07 12:00:00', 500, 'TestType5'),
(36, 36, '2023-07-07 12:00:00', 600, 'TestType6'),
(37, 37, '2023-07-07 12:00:00', 700, 'TestType7'),
(38, 38, '2023-07-07 12:00:00', 800, 'TestType8'),
(39, 39, '2023-07-07 12:00:00', 900, 'TestType9'),
(40, 40, '2023-07-07 12:00:00', 1000, 'TestType10'),
(41, 41, '2023-07-07 12:00:00', 1100, 'TestType11'),
(42, 42, '2023-07-07 12:00:00', 1200, 'TestType12'),
(43, 43, '2023-07-07 12:00:00', 1300, 'TestType13'),
(44, 44, '2023-07-07 12:00:00', 1400, 'TestType14'),
(45, 45, '2023-07-07 12:00:00', 1500, 'TestType15'),
(46, 46, '2023-07-07 12:00:00', 1600, 'TestType16'),
(47, 47, '2023-07-07 12:00:00', 1700, 'TestType17'),
(48, 48, '2023-07-07 12:00:00', 1800, 'TestType18'),
(49, 49, '2023-07-07 12:00:00', 1900, 'TestType19'),
(50, 50, '2023-07-07 12:00:00', 2000, 'TestType20');

INSERT INTO `energyconsumption` (`ConsumptionID`, `DeviceID`, `EnergyUsed`, `EnergyTypeID`) VALUES
(31, 31, 100.0, 31),
(32, 32, 200.0, 32),
(33, 33, 300.0, 33),
(34, 34, 400.0, 34),
(35, 35, 500.0, 35),
(36, 36, 600.0, 36),
(37, 37, 700.0, 37),
(38, 38, 800.0, 38),
(39, 39, 900.0, 39),
(40, 40, 1000.0, 40),
(41, 41, 1100.0, 41),
(42, 42, 1200.0, 42),
(43, 43, 1300.0, 43),
(44, 44, 1400.0, 44),
(45, 45, 1500.0, 45),
(46, 46, 1600.0, 46),
(47, 47, 1700.0, 47),
(48, 48, 1800.0, 48),
(49, 49, 1900.0, 49),
(50, 50, 2000.0, 50);

INSERT INTO `schedules` (`ScheduleID`, `DeviceID`, `UserID`, `ScheduleTime`, `Action`) VALUES
(31, 31, 31, '2023-07-07 08:00:00', 'TestAction1'),
(32, 32, 32, '2023-07-07 09:00:00', 'TestAction2'),
(33, 33, 33, '2023-07-07 10:00:00', 'TestAction3'),
(34, 34, 34, '2023-07-07 11:00:00', 'TestAction4'),
(35, 35, 35, '2023-07-07 12:00:00', 'TestAction5'),
(36, 36, 36, '2023-07-07 13:00:00', 'TestAction6'),
(37, 37, 37, '2023-07-07 14:00:00', 'TestAction7'),
(38, 38, 38, '2023-07-07 15:00:00', 'TestAction8'),
(39, 39, 39, '2023-07-07 16:00:00', 'TestAction9'),
(40, 40, 40, '2023-07-07 17:00:00', 'TestAction10'),
(41, 41, 41, '2023-07-07 18:00:00', 'TestAction11'),
(42, 42, 42, '2023-07-07 19:00:00', 'TestAction12'),
(43, 43, 43, '2023-07-07 20:00:00', 'TestAction13'),
(44, 44, 44, '2023-07-07 21:00:00', 'TestAction14'),
(45, 45, 45, '2023-07-07 22:00:00', 'TestAction15'),
(46, 46, 46, '2023-07-07 23:00:00', 'TestAction16'),
(47, 47, 47, '2023-07-08 00:00:00', 'TestAction17'),
(48, 48, 48, '2023-07-08 01:00:00', 'TestAction18'),
(49, 49, 49, '2023-07-08 02:00:00', 'TestAction19'),
(50, 50, 50, '2023-07-08 03:00:00', 'TestAction20');

INSERT INTO `userpreferences` (`PreferenceID`, `UserID`, `PreferenceType`, `PreferenceValue`) VALUES
(31, 31, 'TestPreferenceType1', 'TestPreferenceValue1'),
(32, 32, 'TestPreferenceType2', 'TestPreferenceValue2'),
(33, 33, 'TestPreferenceType3', 'TestPreferenceValue3'),
(34, 34, 'TestPreferenceType4', 'TestPreferenceValue4'),
(35, 35, 'TestPreferenceType5', 'TestPreferenceValue5'),
(36, 36, 'TestPreferenceType6', 'TestPreferenceValue6'),
(37, 37, 'TestPreferenceType7', 'TestPreferenceValue7'),
(38, 38, 'TestPreferenceType8', 'TestPreferenceValue8'),
(39, 39, 'TestPreferenceType9', 'TestPreferenceValue9'),
(40, 40, 'TestPreferenceType10', 'TestPreferenceValue10'),
(41, 41, 'TestPreferenceType11', 'TestPreferenceValue11'),
(42, 42, 'TestPreferenceType12', 'TestPreferenceValue12'),
(43, 43, 'TestPreferenceType13', 'TestPreferenceValue13'),
(44, 44, 'TestPreferenceType14', 'TestPreferenceValue14'),
(45, 45, 'TestPreferenceType15', 'TestPreferenceValue15'),
(46, 46, 'TestPreferenceType16', 'TestPreferenceValue16'),
(47, 47, 'TestPreferenceType17', 'TestPreferenceValue17'),
(48, 48, 'TestPreferenceType18', 'TestPreferenceValue18'),
(49, 49, 'TestPreferenceType19', 'TestPreferenceValue19'),
(50, 50, 'TestPreferenceType20', 'TestPreferenceValue20');

INSERT INTO `alerts` (`AlertID`, `DeviceID`, `AlertTypeID`, `AlertMessage`, `Timestamp`) VALUES
(31, 31, 31, 'Test alert message 1', '2023-07-07 12:00:00'),
(32, 32, 32, 'Test alert message 2', '2023-07-07 12:00:00'),
(33, 33, 33, 'Test alert message 3', '2023-07-07 12:00:00'),
(34, 34, 34, 'Test alert message 4', '2023-07-07 12:00:00'),
(35, 35, 35, 'Test alert message 5', '2023-07-07 12:00:00'),
(36, 36, 36, 'Test alert message 6', '2023-07-07 12:00:00'),
(37, 37, 37, 'Test alert message 7', '2023-07-07 12:00:00'),
(38, 38, 38, 'Test alert message 8', '2023-07-07 12:00:00'),
(39, 39, 39, 'Test alert message 9', '2023-07-07 12:00:00'),
(40, 40, 40, 'Test alert message 10', '2023-07-07 12:00:00'),
(41, 41, 41, 'Test alert message 11', '2023-07-07 12:00:00'),
(42, 42, 42, 'Test alert message 12', '2023-07-07 12:00:00'),
(43, 43, 43, 'Test alert message 13', '2023-07-07 12:00:00'),
(44, 44, 44, 'Test alert message 14', '2023-07-07 12:00:00'),
(45, 45, 45, 'Test alert message 15', '2023-07-07 12:00:00'),
(46, 46, 46, 'Test alert message 16', '2023-07-07 12:00:00'),
(47, 47, 47, 'Test alert message 17', '2023-07-07 12:00:00'),
(48, 48, 48, 'Test alert message 18', '2023-07-07 12:00:00'),
(49, 49, 49, 'Test alert message 19', '2023-07-07 12:00:00'),
(50, 50, 50, 'Test alert message 20', '2023-07-07 12:00:00');

-- New Datas

-- DEVICES

-- Door Locks
INSERT INTO devices (DeviceName, DeviceTypeID, UserID, Location, Status) 
VALUES ('Front Door Lock', 3, 1, 'Front Door', 'Unlocked');

INSERT INTO devices (DeviceName, DeviceTypeID, UserID, Location, Status) 
VALUES ('Back Door Lock', 3, 1, 'Backyard', 'Unlocked');

-- CCTV Cameras
INSERT INTO devices (DeviceName, DeviceTypeID, UserID, Location, Status) 
VALUES ('Front Door CCTV', 2, 1, 'Front Door', 'Off');

INSERT INTO devices (DeviceName, DeviceTypeID, UserID, Location, Status) 
VALUES ('Backyard CCTV', 2, 1, 'Backyard', 'Off');

-- Temperature Sensor
INSERT INTO devices (DeviceName, DeviceTypeID, UserID, Location, Status) 
VALUES ('Living Room Temperature Sensor', 1, 1, 'Living Room', 'Active'); -- New temperature sensor device

-- Light Devices
INSERT INTO devices (DeviceName, DeviceTypeID, UserID, Location, Status) 
VALUES ('Living Room Light', 4, 1, 'Living Room', 'On'); -- New light device

INSERT INTO devices (DeviceName, DeviceTypeID, UserID, Location, Status) 
VALUES ('Bedroom Light', 4, 1, 'Bedroom', 'On'); -- New light device

-- Room Mapping

-- Mapping Door Locks to Rooms
INSERT INTO deviceroommapping (DeviceID, RoomID) VALUES (51, 2); -- Front Door Lock to Front Door
INSERT INTO deviceroommapping (DeviceID, RoomID) VALUES (52, 3); -- Back Door Lock to Backyard

-- Mapping CCTV Cameras to Rooms
INSERT INTO deviceroommapping (DeviceID, RoomID) VALUES (53, 2); -- Front Door CCTV to Front Door
INSERT INTO deviceroommapping (DeviceID, RoomID) VALUES (54, 3); -- Backyard CCTV to Backyard

-- Mapping Temperature Sensor to Room
INSERT INTO deviceroommapping (DeviceID, RoomID) VALUES (55, 1); -- Temperature Sensor to Living Room

-- Mapping Light Devices to Rooms
INSERT INTO deviceroommapping (DeviceID, RoomID) VALUES (56, 1); -- Living Room Light to Living Room
INSERT INTO deviceroommapping (DeviceID, RoomID) VALUES (57, 4); -- Bedroom Light to Bedroom

-- Device Data

-- Temperature Data for the Living Room Temperature Sensor
INSERT INTO devicedata (DeviceID, Timestamp, DataValue, DataType) 
VALUES (55, NOW(), 28, 'Temperature'); -- Initial temperature data

-- Status data for Lights (if additional data records are needed)
INSERT INTO devicedata (DeviceID, Timestamp, DataValue, DataType) 
VALUES (56, NOW(), 1, 'Status'); -- Living Room Light, On

INSERT INTO devicedata (DeviceID, Timestamp, DataValue, DataType) 
VALUES (57, NOW(), 1, 'Status'); -- Bedroom Light, On

-- Updating datas status

UPDATE devices
SET Status = 'Off'
WHERE DeviceTypeID = 2;

UPDATE devices
SET Status = 'Unlocked'
WHERE DeviceTypeID = 3;

UPDATE devices
SET Status = 'On'
WHERE DeviceTypeID = 4;


