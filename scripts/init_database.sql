/*
**************************************************
careate database and schemas
***************************************************
Script purpose:
This script creates a new database named 'Datawarehouse' after checking if it already exists.
If the database exists ,it is dropped and recreated. Additionly, the script aet up three schemas within the database : bronze,silver,gold
WARNING:
Running this script will drop the entire 'Datawarehouse' databae if it exists.
All data in the database will be permanently deleted with caution and ensures you have proper backups before running this scripts
*/
USE master;
GO
--Drp and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN 
ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
DROP DATABASE DataWarehouse;
END;
GO
  --create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
USE DataWarehouse;
GO
  --create schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
