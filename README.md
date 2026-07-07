# Smart Home IoT Database

A relational database design for a smart home platform, built as a final project for a MySQL / Database Design course. The project covers schema design, referential integrity, automated triggers, and stored procedures for a realistic IoT device-management scenario.

## Overview

The schema models a smart home system where users own and control multiple devices (thermostats, cameras, door locks, lights, sensors, etc.) across rooms, with supporting data for schedules, energy consumption, alerts, and user preferences.

![ERD Diagram](./ERD.png)

## Schema

**12 tables**, fully normalized with foreign key constraints:

| Table | Purpose |
|---|---|
| `users` | Account and contact info |
| `devices` | Registered smart devices, linked to a user and device type |
| `devicetypes` | Lookup table (Thermostat, Camera, DoorLock, LightBulb, etc.) |
| `devicedata` | Time-series sensor readings (temperature, battery level, etc.) |
| `rooms` | Rooms per user |
| `deviceroommapping` | Many-to-many mapping between devices and rooms |
| `schedules` | Scheduled actions per device (e.g. turn on at 8am) |
| `energyconsumption` | Energy usage per device |
| `EnergyType` | Lookup table for energy source (Electricity, Solar, Gas, etc.) |
| `alerts` | Alerts raised per device |
| `alerttypes` | Lookup table for alert categories |
| `error_logs` | Captures errors raised by stored procedures |

See `IOT_createtables.sql` for full DDL.

## Automation: Trigger

`OpenDoorsOnHighTemperature` — an `AFTER UPDATE` trigger on `devicedata`. When a new temperature reading exceeds 30°, it automatically unlocks all door-lock devices, modeling an emergency safety response (e.g. fire risk).

## Automation: Stored Procedure

`ManageSecurity()` — a "night mode" / lockdown routine that:
- Locks all door-lock devices
- Turns off all light devices
- Turns on all camera devices
- Uses `DECLARE EXIT HANDLER FOR SQLEXCEPTION` to catch failures and log them into `error_logs` instead of letting the procedure fail silently

## Files

- `IOT_createtables.sql` — schema DDL (tables, keys, constraints)
- `IOT_insertdata.sql` — seed data for testing the schema
- `Function_Trigger.sql` — the trigger and stored procedure described above
- `Test.sql` — example queries and a demonstration of the trigger firing (updates a temperature reading above 30 to confirm doors unlock)

## Running it locally

```bash
mysql -u root -p < IOT_createtables.sql
mysql -u root -p < IOT_insertdata.sql
mysql -u root -p < Function_Trigger.sql
```

Then run the queries in `Test.sql` to see the trigger and stored procedure in action.

## Notes

- This was built as a coursework project focused on schema design and SQL automation (triggers/procedures), not as a production system.
- Passwords are stored as plaintext in the seed data for simplicity; a production version would hash credentials (e.g. bcrypt) before storage.
- Built and tested against MySQL 8.
