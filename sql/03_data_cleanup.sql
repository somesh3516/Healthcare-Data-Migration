/*
===============================================================================
Healthcare Data Migration
03 - Organization Deduplication
===============================================================================

Purpose:
    Removes exact duplicate organization rows before the unique identifier index is created.

Source:
    Refactored from the original working development script. Development-only
    checks and duplicate statements were removed without changing the final
    analytics view calculations.
===============================================================================
*/

USE healthcare_migration;

DROP TABLE IF EXISTS organizations_dedup;

CREATE TABLE organizations_dedup AS
SELECT DISTINCT *
FROM organizations;

DROP TABLE organizations;
RENAME TABLE organizations_dedup TO organizations;
