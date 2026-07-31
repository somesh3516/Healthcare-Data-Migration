/*
===============================================================================
Healthcare Data Migration
01 - Database Setup and Required Schema Updates
===============================================================================

Purpose:
    Creates the database and applies the final schema definitions and column updates used by the working project.

Source:
    Refactored from the original working development script. Development-only
    checks and duplicate statements were removed without changing the final
    analytics view calculations.
===============================================================================
*/

USE healthcare_migration;

CREATE DATABASE IF NOT EXISTS healthcare_migration;
USE healthcare_migration;

CREATE TABLE IF NOT EXISTS careplans (
    Id VARCHAR(100),
    START TEXT,
    STOP TEXT,
    PATIENT VARCHAR(100),
    ENCOUNTER VARCHAR(100),
    CODE VARCHAR(100),
    DESCRIPTION TEXT,
    REASONCODE VARCHAR(100),
    REASONDESCRIPTION TEXT
);

CREATE TABLE IF NOT EXISTS devices (
    START TEXT,
    STOP TEXT,
    PATIENT VARCHAR(100),
    ENCOUNTER VARCHAR(100),
    CODE VARCHAR(100),
    DESCRIPTION TEXT,
    UDI TEXT
);

CREATE TABLE IF NOT EXISTS imaging_studies (
    Id VARCHAR(100),
    DATE TEXT,
    PATIENT VARCHAR(100),
    ENCOUNTER VARCHAR(100),
    SERIES_UID VARCHAR(255),
    BODYSITE_CODE VARCHAR(100),
    BODYSITE_DESCRIPTION TEXT,
    MODALITY_CODE VARCHAR(100),
    MODALITY_DESCRIPTION TEXT,
    INSTANCE_UID VARCHAR(255),
    SOP_CODE VARCHAR(100),
    SOP_DESCRIPTION TEXT,
    PROCEDURE_CODE VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS payer_transitions (
    PATIENT VARCHAR(100),
    START_YEAR TEXT,
    END_YEAR TEXT,
    PAYER VARCHAR(100),
    OWNERSHIP TEXT
);

-- This is the final payer schema from the working development script.
DROP TABLE IF EXISTS payers;
CREATE TABLE payers (
    Id VARCHAR(100),
    NAME TEXT,
    ADDRESS TEXT,
    CITY TEXT,
    STATE_HEADQUARTERED TEXT,
    ZIP VARCHAR(20),
    PHONE VARCHAR(50),
    AMOUNT_COVERED VARCHAR(50),
    AMOUNT_UNCOVERED VARCHAR(50),
    REVENUE VARCHAR(50),
    COVERED_ENCOUNTERS VARCHAR(50),
    UNCOVERED_ENCOUNTERS VARCHAR(50),
    COVERED_MEDICATIONS VARCHAR(50),
    UNCOVERED_MEDICATIONS VARCHAR(50),
    COVERED_PROCEDURES VARCHAR(50),
    UNCOVERED_PROCEDURES VARCHAR(50),
    COVERED_IMMUNIZATIONS VARCHAR(50),
    UNCOVERED_IMMUNIZATIONS VARCHAR(50),
    UNIQUE_CUSTOMERS VARCHAR(50),
    QOLS_AVG VARCHAR(50),
    MEMBER_MONTHS VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS supplies (
    DATE TEXT,
    PATIENT VARCHAR(100),
    ENCOUNTER VARCHAR(100),
    CODE VARCHAR(100),
    DESCRIPTION TEXT,
    QUANTITY TEXT
);

ALTER TABLE conditions MODIFY COLUMN CODE VARCHAR(50);
ALTER TABLE procedures MODIFY COLUMN CODE VARCHAR(50);
ALTER TABLE observations MODIFY COLUMN VALUE VARCHAR(255);
ALTER TABLE encounters MODIFY COLUMN ORGANIZATION VARCHAR(100);
