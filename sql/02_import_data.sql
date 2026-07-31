/*
===============================================================================
Healthcare Data Migration
02 - CSV Imports
===============================================================================

Purpose:
    Loads each Synthea CSV once after the required schema updates have been applied.

Source:
    Refactored from the original working development script. Development-only
    checks and duplicate statements were removed without changing the final
    analytics view calculations.
===============================================================================
*/

USE healthcare_migration;

-- Replace C:/PATH/TO/PROJEC1T with your local repository path.

TRUNCATE TABLE patients;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/patients.csv'
INTO TABLE patients
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE providers;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/providers.csv'
INTO TABLE providers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE organizations;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/organizations.csv'
INTO TABLE organizations
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE encounters;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/encounters.csv'
INTO TABLE encounters
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE conditions;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/conditions.csv'
INTO TABLE conditions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE medications;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/medications.csv'
INTO TABLE medications
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE procedures;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/procedures.csv'
INTO TABLE procedures
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE observations;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/observations.csv'
INTO TABLE observations
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE allergies;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/allergies.csv'
INTO TABLE allergies
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE immunizations;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/immunizations.csv'
INTO TABLE immunizations
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE careplans;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/careplans.csv'
INTO TABLE careplans
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE devices;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/devices.csv'
INTO TABLE devices
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE imaging_studies;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/imaging_studies.csv'
INTO TABLE imaging_studies
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE payers;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/payers.csv'
INTO TABLE payers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE payer_transitions;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/payer_transitions.csv'
INTO TABLE payer_transitions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE supplies;

LOAD DATA LOCAL INFILE 'C:/Users/somehs/Documents/healthcare-data-migration/data/raw/supplies.csv'
INTO TABLE supplies
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

