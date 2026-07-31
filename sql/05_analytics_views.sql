/*
===============================================================================
Healthcare Data Migration
05 - Final Analytics Views
===============================================================================

Purpose:
    Creates the exact final version of each of the six Power BI reporting views found in the working development script.

Source:
    Refactored from the original working development script. Development-only
    checks and duplicate statements were removed without changing the final
    analytics view calculations.
===============================================================================
*/

USE healthcare_migration;

CREATE OR REPLACE VIEW vw_patient_demographics AS
SELECT
    Id AS patient_id,
    FIRST AS first_name,
    LAST AS last_name,
    GENDER AS gender,
    RACE AS race,
    ETHNICITY AS ethnicity,
    NULLIF(TRIM(MARITAL), '') AS marital_status,
    CITY AS city,
    STATE AS state,
    COUNTY AS county,
    NULLIF(TRIM(ZIP), '') AS zip_code,
    LAT AS latitude,
    LON AS longitude,

    STR_TO_DATE(NULLIF(TRIM(BIRTHDATE), ''), '%Y-%m-%d') AS birth_date,
    STR_TO_DATE(NULLIF(TRIM(DEATHDATE), ''), '%Y-%m-%d') AS death_date,

    TIMESTAMPDIFF(
        YEAR,
        STR_TO_DATE(NULLIF(TRIM(BIRTHDATE), ''), '%Y-%m-%d'),
        COALESCE(
            STR_TO_DATE(NULLIF(TRIM(DEATHDATE), ''), '%Y-%m-%d'),
            CURDATE()
        )
    ) AS age,

    CASE
        WHEN DEATHDATE IS NULL OR TRIM(DEATHDATE) = ''
            THEN 'Living'
        ELSE 'Deceased'
    END AS patient_status,

    ROUND(HEALTHCARE_EXPENSES, 2) AS healthcare_expenses,
    ROUND(HEALTHCARE_COVERAGE, 2) AS healthcare_coverage,
    ROUND(
        HEALTHCARE_EXPENSES - HEALTHCARE_COVERAGE,
        2
    ) AS estimated_out_of_pocket_cost

FROM patients;

CREATE OR REPLACE VIEW vw_encounter_summary AS
SELECT
    e.Id AS encounter_id,
    e.PATIENT AS patient_id,
    e.ORGANIZATION AS organization_id,
    e.PROVIDER AS provider_id,
    e.PAYER AS payer_id,

    STR_TO_DATE(NULLIF(TRIM(e.START), ''), '%Y-%m-%dT%H:%i:%sZ') AS encounter_start,
    STR_TO_DATE(NULLIF(TRIM(e.STOP), ''), '%Y-%m-%dT%H:%i:%sZ') AS encounter_stop,

    e.ENCOUNTERCLASS AS encounter_class,
    e.CODE AS encounter_code,
    e.DESCRIPTION AS encounter_description,

    ROUND(e.BASE_ENCOUNTER_COST, 2) AS base_encounter_cost,
    ROUND(e.TOTAL_CLAIM_COST, 2) AS total_claim_cost,
    ROUND(e.PAYER_COVERAGE, 2) AS payer_coverage,

    ROUND(
        e.TOTAL_CLAIM_COST - e.PAYER_COVERAGE,
        2
    ) AS estimated_patient_responsibility,

    e.REASONCODE AS reason_code,
    e.REASONDESCRIPTION AS reason_description,

    TIMESTAMPDIFF(
        MINUTE,
        STR_TO_DATE(NULLIF(TRIM(e.START), ''), '%Y-%m-%dT%H:%i:%sZ'),
        STR_TO_DATE(NULLIF(TRIM(e.STOP), ''), '%Y-%m-%dT%H:%i:%sZ')
    ) AS encounter_duration_minutes,

    DATE(
        STR_TO_DATE(NULLIF(TRIM(e.START), ''), '%Y-%m-%dT%H:%i:%sZ')
    ) AS encounter_date,

    YEAR(
        STR_TO_DATE(NULLIF(TRIM(e.START), ''), '%Y-%m-%dT%H:%i:%sZ')
    ) AS encounter_year,

    MONTH(
        STR_TO_DATE(NULLIF(TRIM(e.START), ''), '%Y-%m-%dT%H:%i:%sZ')
    ) AS encounter_month

FROM encounters e;

CREATE OR REPLACE VIEW vw_provider_performance AS
SELECT
    p.Id AS provider_id,
    p.ORGANIZATION AS organization_id,
    p.NAME AS provider_name,
    p.GENDER AS provider_gender,
    p.SPECIALITY AS specialty,
    p.ADDRESS AS provider_address,
    p.CITY AS city,
    p.STATE AS state,
    p.ZIP AS zip_code,
    p.LAT AS latitude,
    p.LON AS longitude,
    p.UTILIZATION AS source_utilization,

    COUNT(e.encounter_id) AS total_encounters,
    COUNT(DISTINCT e.patient_id) AS unique_patients,

    ROUND(
        COUNT(e.encounter_id) /
        NULLIF(COUNT(DISTINCT e.patient_id), 0),
        2
    ) AS encounters_per_patient,

    ROUND(
        AVG(e.encounter_duration_minutes),
        2
    ) AS average_encounter_duration_minutes,

    ROUND(
        COALESCE(SUM(e.total_claim_cost), 0),
        2
    ) AS total_claim_cost,

    ROUND(
        COALESCE(AVG(e.total_claim_cost), 0),
        2
    ) AS average_claim_cost,

    ROUND(
        COALESCE(SUM(e.payer_coverage), 0),
        2
    ) AS total_payer_coverage,

    ROUND(
        COALESCE(SUM(e.estimated_patient_responsibility), 0),
        2
    ) AS total_patient_responsibility,

    ROUND(
        COALESCE(AVG(e.estimated_patient_responsibility), 0),
        2
    ) AS average_patient_responsibility,

    MIN(e.encounter_date) AS first_encounter_date,
    MAX(e.encounter_date) AS most_recent_encounter_date

FROM providers p
LEFT JOIN vw_encounter_summary e
    ON p.Id = e.provider_id

GROUP BY
    p.Id,
    p.ORGANIZATION,
    p.NAME,
    p.GENDER,
    p.SPECIALITY,
    p.ADDRESS,
    p.CITY,
    p.STATE,
    p.ZIP,
    p.LAT,
    p.LON,
    p.UTILIZATION;

CREATE OR REPLACE VIEW vw_condition_prevalence AS
SELECT
    c.CODE AS condition_code,
    c.DESCRIPTION AS condition_description,

    CASE
        WHEN LOWER(c.DESCRIPTION) LIKE '%covid%'
          OR LOWER(c.DESCRIPTION) LIKE '%fever%'
          OR LOWER(c.DESCRIPTION) LIKE '%cough%'
          OR LOWER(c.DESCRIPTION) LIKE '%fatigue%'
          OR LOWER(c.DESCRIPTION) LIKE '%pneumonia%'
          OR LOWER(c.DESCRIPTION) LIKE '%respiratory%'
          OR LOWER(c.DESCRIPTION) LIKE '%hypoxemia%'
          OR LOWER(c.DESCRIPTION) LIKE '%dyspnea%'
          OR LOWER(c.DESCRIPTION) LIKE '%wheezing%'
          OR LOWER(c.DESCRIPTION) LIKE '%muscle pain%'
          OR LOWER(c.DESCRIPTION) LIKE '%loss of taste%'
          OR LOWER(c.DESCRIPTION) LIKE '%sputum%'
            THEN 'Acute / Infectious'

        WHEN LOWER(c.DESCRIPTION) LIKE '%hypertension%'
          OR LOWER(c.DESCRIPTION) LIKE '%obesity%'
          OR LOWER(c.DESCRIPTION) LIKE '%prediabetes%'
          OR LOWER(c.DESCRIPTION) LIKE '%hyperlipidemia%'
          OR LOWER(c.DESCRIPTION) LIKE '%chronic%'
            THEN 'Chronic'

        ELSE 'Other'
    END AS condition_category,

    COUNT(*) AS total_condition_records,
    COUNT(DISTINCT c.PATIENT) AS unique_patients,
    COUNT(DISTINCT c.ENCOUNTER) AS unique_encounters,

    ROUND(
        COUNT(*) / NULLIF(COUNT(DISTINCT c.PATIENT), 0),
        2
    ) AS records_per_patient,

    MIN(
        STR_TO_DATE(NULLIF(TRIM(c.START), ''), '%Y-%m-%d')
    ) AS earliest_condition_start,

    MAX(
        STR_TO_DATE(NULLIF(TRIM(c.START), ''), '%Y-%m-%d')
    ) AS latest_condition_start,

    SUM(c.STOP IS NULL OR TRIM(c.STOP) = '')
        AS active_condition_records,

    SUM(c.STOP IS NOT NULL AND TRIM(c.STOP) <> '')
        AS resolved_condition_records,

    ROUND(
        100.0 * COUNT(DISTINCT c.PATIENT) /
        NULLIF((SELECT COUNT(*) FROM patients), 0),
        2
    ) AS patient_prevalence_percent

FROM conditions c
GROUP BY
    c.CODE,
    c.DESCRIPTION;

CREATE OR REPLACE VIEW vw_medication_usage AS
SELECT
    m.CODE AS medication_code,
    m.DESCRIPTION AS medication_description,

    COUNT(*) AS total_medication_records,
    COUNT(DISTINCT m.PATIENT) AS unique_patients,
    COUNT(DISTINCT m.ENCOUNTER) AS unique_encounters,
    COUNT(DISTINCT m.PAYER) AS unique_payers,

    ROUND(
        COUNT(*) / NULLIF(COUNT(DISTINCT m.PATIENT), 0),
        2
    ) AS prescriptions_per_patient,

    MIN(STR_TO_DATE(NULLIF(TRIM(m.START), ''), '%Y-%m-%d')) AS earliest_medication_start,
    MAX(STR_TO_DATE(NULLIF(TRIM(m.START), ''), '%Y-%m-%d')) AS latest_medication_start,

    SUM(m.STOP IS NULL OR TRIM(m.STOP) = '') AS active_medication_records,
    SUM(m.STOP IS NOT NULL AND TRIM(m.STOP) <> '') AS completed_medication_records,

    ROUND(SUM(m.BASE_COST), 2) AS total_base_cost,
    ROUND(AVG(m.BASE_COST), 2) AS average_base_cost,

    ROUND(SUM(m.TOTALCOST), 2) AS total_medication_cost,
    ROUND(AVG(m.TOTALCOST), 2) AS average_medication_cost,

    ROUND(SUM(m.PAYER_COVERAGE), 2) AS total_payer_coverage,

    ROUND(
        SUM(m.TOTALCOST - m.PAYER_COVERAGE),
        2
    ) AS total_patient_responsibility

FROM medications m
GROUP BY
    m.CODE,
    m.DESCRIPTION;

CREATE OR REPLACE VIEW vw_payer_summary AS
SELECT
    p.Id AS payer_id,
    p.NAME AS payer_name,
    p.CITY AS city,
    p.STATE_HEADQUARTERED AS state_headquartered,

    COUNT(DISTINCT e.Id) AS total_encounters,
    COUNT(DISTINCT e.PATIENT) AS unique_patients,
    COUNT(DISTINCT e.PROVIDER) AS unique_providers,

    ROUND(SUM(e.TOTAL_CLAIM_COST), 2) AS total_claim_cost,
    ROUND(AVG(e.TOTAL_CLAIM_COST), 2) AS average_claim_cost,
    ROUND(SUM(e.PAYER_COVERAGE), 2) AS total_payer_coverage,

    ROUND(
        SUM(e.TOTAL_CLAIM_COST - e.PAYER_COVERAGE),
        2
    ) AS total_patient_responsibility,

    ROUND(
        (SUM(e.PAYER_COVERAGE) / NULLIF(SUM(e.TOTAL_CLAIM_COST), 0)) * 100,
        2
    ) AS coverage_percentage,

    MIN(STR_TO_DATE(e.START, '%Y-%m-%dT%H:%i:%sZ')) AS first_encounter,
    MAX(STR_TO_DATE(e.START, '%Y-%m-%dT%H:%i:%sZ')) AS last_encounter

FROM payers p
LEFT JOIN encounters e
    ON p.Id = e.PAYER

GROUP BY
    p.Id,
    p.NAME,
    p.CITY,
    p.STATE_HEADQUARTERED;
