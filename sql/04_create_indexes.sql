/*
===============================================================================
Healthcare Data Migration
04 - Indexes
===============================================================================

Purpose:
    Creates the final unique and relationship indexes retained from the working development script.

Source:
    Refactored from the original working development script. Development-only
    checks and duplicate statements were removed without changing the final
    analytics view calculations.
===============================================================================
*/

USE healthcare_migration;

CREATE UNIQUE INDEX idx_patients_id ON patients(Id);
CREATE UNIQUE INDEX idx_encounters_id ON encounters(Id);
CREATE UNIQUE INDEX idx_organizations_id ON organizations(Id);
CREATE UNIQUE INDEX idx_providers_id ON providers(Id);
CREATE UNIQUE INDEX idx_payers_id ON payers(Id);

CREATE INDEX idx_encounters_patient ON encounters(PATIENT);
CREATE INDEX idx_encounters_provider ON encounters(PROVIDER);
CREATE INDEX idx_encounters_payer ON encounters(PAYER);
CREATE INDEX idx_encounters_organization ON encounters(ORGANIZATION);

CREATE INDEX idx_allergies_patient ON allergies(PATIENT);
CREATE INDEX idx_allergies_encounter ON allergies(ENCOUNTER);
CREATE INDEX idx_careplans_patient ON careplans(PATIENT);
CREATE INDEX idx_careplans_encounter ON careplans(ENCOUNTER);
CREATE INDEX idx_conditions_patient ON conditions(PATIENT);
CREATE INDEX idx_conditions_encounter ON conditions(ENCOUNTER);
CREATE INDEX idx_devices_patient ON devices(PATIENT);
CREATE INDEX idx_devices_encounter ON devices(ENCOUNTER);
CREATE INDEX idx_imaging_patient ON imaging_studies(PATIENT);
CREATE INDEX idx_imaging_encounter ON imaging_studies(ENCOUNTER);
CREATE INDEX idx_immunizations_patient ON immunizations(PATIENT);
CREATE INDEX idx_immunizations_encounter ON immunizations(ENCOUNTER);
CREATE INDEX idx_medications_patient ON medications(PATIENT);
CREATE INDEX idx_medications_encounter ON medications(ENCOUNTER);
CREATE INDEX idx_medications_payer ON medications(PAYER);
CREATE INDEX idx_observations_patient ON observations(PATIENT);
CREATE INDEX idx_observations_encounter ON observations(ENCOUNTER);
CREATE INDEX idx_procedures_patient ON procedures(PATIENT);
CREATE INDEX idx_procedures_encounter ON procedures(ENCOUNTER);
CREATE INDEX idx_supplies_patient ON supplies(PATIENT);
CREATE INDEX idx_supplies_encounter ON supplies(ENCOUNTER);
CREATE INDEX idx_payer_transitions_patient ON payer_transitions(PATIENT);
CREATE INDEX idx_payer_transitions_payer ON payer_transitions(PAYER);
SHOW INDEX FROM patients;