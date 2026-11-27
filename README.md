# Student Performance and Attendance Analytics System

B.Tech CSE – II Year | Roll No.: 2503200101285
Institute: ABES Engineering College, Ghaziabad | Session: 2026–2027

## Folder structure
```
student_performance_project/
├── data/student_performance.csv        # sample (synthetic) dataset, 100 students
├── python/analyze.py                   # data cleaning + KPI calculation
├── reports/                            # generated: cleaned CSV + summary.txt
├── sql/
│   ├── 01_schema.sql                   # Oracle tables
│   ├── 02_grade_procedure.sql          # PL/SQL grade procedure
│   ├── 03_analysis_queries.sql         # analysis queries
│   └── 04_sample_data_load.sql         # staging table + load
├── dashboard/index.html                # browser dashboard (open in Chrome)
└── powerbi/POWER_BI_GUIDE.md           # steps to build the Power BI report
```

## How to run
1. `pip install pandas`
2. `python python/analyze.py`  → creates `reports/cleaned_student_performance.csv` and `reports/summary.txt`
3. Oracle: run `sql/01_schema.sql`, import the CSV into `STUDENT_STAGE` (see `04_sample_data_load.sql`), then run `02` and `03`.
4. Open `dashboard/index.html` in a browser.
5. Power BI: follow `powerbi/POWER_BI_GUIDE.md`.

Note: the dataset is synthetic demo data.
"# HCL_PROJECT" 
