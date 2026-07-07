CREATE TABLE `alerttypes` (
  `AlertTypeID` int NOT NULL AUTO_INCREMENT,
  `AlertTypeName` varchar(255) NOT NULL,
  `Description` text,
  PRIMARY KEY (`AlertTypeID`)
);

CREATE TABLE `EnergyType` (
  `EnergyTypeID` int NOT NULL AUTO_INCREMENT,
  `TypeName` varchar(255) NOT NULL,
  PRIMARY KEY (`EnergyTypeID`)
);

CREATE TABLE `devicetypes` (
  `DeviceTypeID` int NOT NULL AUTO_INCREMENT,
  `DeviceTypeName` varchar(255) NOT NULL,
  PRIMARY KEY (`DeviceTypeID`)
);

CREATE TABLE `users` (
  `UserID` int NOT NULL AUTO_INCREMENT,
  `UserName` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Address` varchar(255),
  PRIMARY KEY (`UserID`)
);

CREATE TABLE `devices` (
  `DeviceID` int NOT NULL AUTO_INCREMENT,
  `DeviceName` varchar(255) NOT NULL,
  `DeviceTypeID` int NOT NULL,
  `UserID` int,
  `Location` varchar(255),
  `Status` varchar(50) NOT NULL DEFAULT 'Unknown',
  PRIMARY KEY (`DeviceID`),
  FOREIGN KEY (`DeviceTypeID`) REFERENCES `devicetypes` (`DeviceTypeID`),
  FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`)
);

CREATE TABLE `rooms` (
  `RoomID` int NOT NULL AUTO_INCREMENT,
  `RoomName` varchar(255) NOT NULL,
  `UserID` int NOT NULL,
  PRIMARY KEY (`RoomID`),
  FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`)
);

CREATE TABLE `deviceroommapping` (
  `MappingID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` int,
  `RoomID` int,
  PRIMARY KEY (`MappingID`),
  FOREIGN KEY (`DeviceID`) REFERENCES `devices` (`DeviceID`),
  FOREIGN KEY (`RoomID`) REFERENCES `rooms` (`RoomID`)
);

CREATE TABLE `devicedata` (
  `DataID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` int NOT NULL,
  `Timestamp` datetime NOT NULL,
  `DataValue` int NOT NULL,
  `DataType` varchar(255) NOT NULL,
  PRIMARY KEY (`DataID`),
  FOREIGN KEY (`DeviceID`) REFERENCES `devices` (`DeviceID`)
);

CREATE TABLE `energyconsumption` (
  `ConsumptionID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` int,
  `EnergyUsed` float NOT NULL,
  `EnergyTypeID` int NOT NULL,
  PRIMARY KEY (`ConsumptionID`),
  FOREIGN KEY (`DeviceID`) REFERENCES `devices` (`DeviceID`),
  FOREIGN KEY (`EnergyTypeID`) REFERENCES `EnergyType` (`EnergyTypeID`)
);

CREATE TABLE `schedules` (
  `ScheduleID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` int NOT NULL,
  `UserID` int NOT NULL,
  `ScheduleTime` datetime NOT NULL,
  `Action` varchar(255),
  PRIMARY KEY (`ScheduleID`),
  FOREIGN KEY (`DeviceID`) REFERENCES `devices` (`DeviceID`),
  FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`)
);

CREATE TABLE `userpreferences` (
  `PreferenceID` int NOT NULL AUTO_INCREMENT,
  `UserID` int NOT NULL,
  `PreferenceType` varchar(255),
  `PreferenceValue` varchar(255),
  PRIMARY KEY (`PreferenceID`),
  FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`)
);

CREATE TABLE `alerts` (
  `AlertID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` int NOT NULL,
  `AlertTypeID` int NOT NULL,
  `AlertMessage` varchar(255),
  `Timestamp` datetime NOT NULL,
  PRIMARY KEY (`AlertID`),
  FOREIGN KEY (`DeviceID`) REFERENCES `devices` (`DeviceID`),
  FOREIGN KEY (`AlertTypeID`) REFERENCES `alerttypes` (`AlertTypeID`)
);

-- New Error Log Table

CREATE TABLE error_logs (
    ErrorID INT AUTO_INCREMENT PRIMARY KEY,
    ErrorMessage TEXT,
    ErrorTimestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

