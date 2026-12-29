# Hospital Patient Flow, Readmissions and Cost Analysis (SQL Server)

## The problem
How do patients use a hospital, how often do they come back, and who pays?

## The data
[Maven Analytics Hospital Patient Records](https://mavenanalytics.io/data-playground/hospital-patient-records): **synthetic** data for about 1,000 patients, January 2011 to February 2022.

| Table | Rows |
|---|---|
| patients | 974 |
| encounters | 27,891 |
| procedures | 47,701 |
| payers | 10 |
| organizations | 1 |

**Tools:** SQL Server, SSMS. **Skills:** joins, aggregation, CTEs, window functions, CASE, date functions.

## Data checks
- No visit ends before it starts.
- 19,541 of 27,891 visits (70%) have no reason recorded.
- 2022 covers only about five weeks.

## Findings

### Patient flow
- Visits peaked in 2014 (3,885), fell each year from 2015 to 2019, and rose 40% from 2020 to 2021.
- Ambulatory visits were the most common (44.9%); inpatient the least (4.1%).
- Inpatient visits lasted longest on average (36.8 hours), although ambulatory visits were far more frequent (12,537 vs 1,135).

### Readmissions (within 30 days)
- 552 of 1,135 inpatient visits (48.6%) were followed by another inpatient admission.
- These came from only 41 of 153 inpatients.
- 10 patients account for about 62% of readmissions (340 of 552).

### Costs and coverage
- About $101.5 million was billed and 30.6% was covered.
- Medicare paid the most (about $19.2 million). Medicaid covered the highest share (94%).
- Uninsured visits were 32% of visits but 49% of the amount billed.
- UnitedHealthcare, Aetna, Humana, Cigna and Anthem each covered under 1%.

### Procedures
- Assessment of health and social care needs was the most common (4,596).
- Renal dialysis was both common (2,746) and costly (average base cost $1,004).

## Recommendations
1. Review the small group of frequently readmitted patients to see which returns are planned and which could be avoided.
2. Check uninsured patients for eligibility for coverage or financial support.
3. Record a visit reason more consistently.

## Limitations
- The data is synthetic, so findings do not describe a real hospital.
- Readmissions include planned returns.
- The very low coverage for some insurers may be a feature of the synthetic data.

## Files
| File | What it does |
|---|---|
| `00_setup_sql_server.sql` | creates the database and loads the data |
| `01_Data_Checks.sql` | data checks |
| `02_Patient_Flow.sql` | visits by year, type and length |
| `03_Readmissions.sql` | 30-day readmissions |
| `04_Costs_and_Coverage.sql` | coverage by payer and top procedures |

To run it, download the CSV files, place them in `C:\hospital_project` and run the setup script.
