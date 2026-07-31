# Healthcare Analytics Dashboard

A complete end-to-end healthcare analytics project built with **MySQL** and **Power BI**. This project demonstrates the process of importing raw healthcare data into a relational database, transforming it into an analytics-ready model, optimizing query performance, and visualizing key healthcare insights through an interactive Power BI dashboard.

---

## Project Overview

This project simulates a real-world healthcare analytics workflow by:

- Importing raw healthcare CSV data into MySQL
- Cleaning and validating imported data
- Optimizing database performance with indexes
- Creating reusable SQL analytics views
- Building an executive Power BI dashboard for healthcare reporting

The goal is to demonstrate practical SQL development, database design, ETL concepts, and business intelligence skills commonly used in healthcare and enterprise analytics.

---

## Technologies Used

- MySQL 8
- SQL
- Power BI Desktop
- Synthea Synthetic Healthcare Dataset

---

## Project Structure

```
Healthcare-Analytics-Project/
│
├── README.md
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_import_data.sql
│   ├── 03_data_cleanup.sql
│   ├── 04_create_indexes.sql
│   ├── 05_analytics_views.sql
│   └── 06_validation_queries.sql
│
├── powerbi/
│   └── Healthcare Analytics Dashboard.pbix
│
├── screenshots/
│   └── dashboard.png
│
└── data/
    └── README.md
```

---

## Database Features

- Normalized relational database design
- Automated CSV import
- Data cleanup and validation
- Performance optimization using indexes
- Analytics-ready SQL views
- Validation queries for quality assurance

---

## Analytics Views

The project includes reusable SQL views for reporting and dashboarding.

| View | Description |
|------|-------------|
| `vw_patient_demographics` | Patient demographics and financial summary |
| `vw_encounter_summary` | Encounter activity and utilization |
| `vw_condition_prevalence` | Most common medical conditions |
| `vw_medication_usage` | Medication utilization analysis |
| `vw_provider_performance` | Provider encounter metrics |
| `vw_payer_summary` | Insurance payer and claims analysis |

---

## Power BI Dashboard

The dashboard provides executive-level healthcare insights including:

- Total Patients
- Total Encounters
- Total Providers
- Total Claims
- Insurance Coverage
- Patient Out-of-Pocket Costs
- Top Medical Conditions
- Encounter Trends
- Encounter Class Distribution
- Payer Claim Analysis

---

## Dashboard Preview
![Healthcare Analytics Dashboard](screenshot/dashboard.png)


## How to Run

### 1. Clone the repository

```bash
git clone https://github.com/yourusername/healthcare-analytics-dashboard.git
```

### 2. Download the Dataset

This project uses the **Synthea Synthetic Healthcare Dataset**.

Download the CSV files from:

https://synthea.mitre.org/downloads

Place the extracted CSV files in your preferred data directory.

---

### 3. Update Import Paths

Open:

```
02_import_data.sql
```

Update each `LOAD DATA LOCAL INFILE` statement to point to your local CSV directory.

Example:

```sql
LOAD DATA LOCAL INFILE '/path/to/data/patients.csv'
```

---

### 4. Execute SQL Scripts

Run the scripts in the following order:

```
01_database_setup.sql
02_import_data.sql
03_data_cleanup.sql
04_create_indexes.sql
05_analytics_views.sql
06_validation_queries.sql
```

---

### 5. Open Power BI

Open:

```
Healthcare Analytics Dashboard.pbix
```

Refresh the data connection after updating the MySQL connection if necessary.

---

## Example Insights

This dashboard enables analysis such as:

- Which encounter types occur most frequently?
- Which medical conditions affect the largest patient populations?
- Which insurance payers have the highest total claim costs?
- How much healthcare cost is covered by insurance versus patient responsibility?
- How have healthcare encounters changed over time?

---

## Skills Demonstrated

- SQL Development
- Database Design
- Data Modeling
- ETL Processes
- Data Validation
- Query Optimization
- Indexing
- Analytics Views
- Power BI
- Dashboard Development
- Business Intelligence
- Healthcare Analytics

---

## Future Improvements

Potential enhancements include:

- Automated ETL using Python
- Incremental data loading
- Stored procedures
- Scheduled refreshes
- Additional Power BI report pages
- Advanced DAX measures
- Predictive analytics

---

## License

This project is intended for educational and portfolio purposes.

The healthcare dataset is generated using the open-source Synthea synthetic patient generator.

---

## Author

**Somesh Dixit**

GitHub: https://github.com/somesh3516
