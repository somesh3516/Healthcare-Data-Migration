/*
===============================================================================
Healthcare Data Migration
06 - Validation Queries
===============================================================================

Purpose:
    Runs concise checks for source row counts, key integrity, orphan references, and the dashboard totals.

Source:
    Refactored from the original working development script. Development-only
    checks and duplicate statements were removed without changing the final
    analytics view calculations.
===============================================================================
*/

USE healthcare_migration;

-- Source row counts
SELECT 'allergies' AS table_name, COUNT(*) AS row_count FROM allergies
UNION ALL SELECT 'careplans', COUNT(*) FROM careplans
UNION ALL SELECT 'conditions', COUNT(*) FROM conditions
UNION ALL SELECT 'devices', COUNT(*) FROM devices
UNION ALL SELECT 'encounters', COUNT(*) FROM encounters
UNION ALL SELECT 'imaging_studies', COUNT(*) FROM imaging_studies
UNION ALL SELECT 'immunizations', COUNT(*) FROM immunizations
UNION ALL SELECT 'medications', COUNT(*) FROM medications
UNION ALL SELECT 'observations', COUNT(*) FROM observations
UNION ALL SELECT 'organizations', COUNT(*) FROM organizations
UNION ALL SELECT 'patients', COUNT(*) FROM patients
UNION ALL SELECT 'payer_transitions', COUNT(*) FROM payer_transitions
UNION ALL SELECT 'payers', COUNT(*) FROM payers
UNION ALL SELECT 'procedures', COUNT(*) FROM procedures
UNION ALL SELECT 'providers', COUNT(*) FROM providers
UNION ALL SELECT 'supplies', COUNT(*) FROM supplies
ORDER BY table_name;

-- Primary entity ID checks
SELECT 'patients' AS table_name, COUNT(*) AS total_rows,
       COUNT(DISTINCT Id) AS unique_ids, SUM(Id IS NULL OR Id = '') AS missing_ids
FROM patients
UNION ALL
SELECT 'encounters', COUNT(*), COUNT(DISTINCT Id), SUM(Id IS NULL OR Id = '') FROM encounters
UNION ALL
SELECT 'organizations', COUNT(*), COUNT(DISTINCT Id), SUM(Id IS NULL OR Id = '') FROM organizations
UNION ALL
SELECT 'providers', COUNT(*), COUNT(DISTINCT Id), SUM(Id IS NULL OR Id = '') FROM providers
UNION ALL
SELECT 'payers', COUNT(*), COUNT(DISTINCT Id), SUM(Id IS NULL OR Id = '') FROM payers;

-- Final dashboard totals
SELECT COUNT(*) AS total_patients,
       COUNT(DISTINCT patient_id) AS unique_patients,
       SUM(patient_status = 'Living') AS living_patients,
       SUM(patient_status = 'Deceased') AS deceased_patients
FROM vw_patient_demographics;

SELECT COUNT(*) AS total_encounters,
       COUNT(DISTINCT encounter_id) AS unique_encounters,
       COUNT(DISTINCT patient_id) AS patients_with_encounters,
       ROUND(SUM(total_claim_cost), 2) AS total_claim_cost,
       ROUND(SUM(payer_coverage), 2) AS total_payer_coverage,
       ROUND(SUM(estimated_patient_responsibility), 2) AS total_patient_responsibility
FROM vw_encounter_summary;

SELECT COUNT(*) AS total_providers,
       SUM(total_encounters) AS assigned_encounters,
       SUM(total_encounters = 0) AS providers_without_encounters,
       SUM(total_encounters > 0) AS providers_with_encounters
FROM vw_provider_performance;

SELECT COUNT(*) AS total_payers,
       SUM(total_encounters) AS total_encounters,
       ROUND(SUM(total_claim_cost), 2) AS total_claim_cost,
       ROUND(SUM(total_payer_coverage), 2) AS total_payer_coverage,
       ROUND(SUM(total_patient_responsibility), 2) AS total_patient_responsibility,
       ROUND(AVG(coverage_percentage), 2) AS average_coverage_percentage
FROM vw_payer_summary;
