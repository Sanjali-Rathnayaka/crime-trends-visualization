# 🔍 Crime Trends Visualization — SQL & Power BI Dashboard

> A full data analysis and visualization pipeline built on the Australian Crime Statistics dataset (2020–2024), using SQL Server for data ingestion and cleaning, and Power BI for interactive dashboard design.

---

## 📌 Project Overview

This project transforms raw crime records into actionable insights using a structured BI workflow. It covers 99,916 reported criminal incidents across suburbs in South Australia, classified by offence type, location, and time. The final output is an interactive Power BI dashboard enabling stakeholders to explore crime trends dynamically.

---

## 👥 Team Members

| Register No | Name |
|---|---|
| D/ADC/24/0005 | Imali Dissanayaka |
| D/ADC/24/0023 | Lihansa Kavinthi |
| D/ADC/24/0042 | R.M.U. Sanjali |
| D/ADC/24/0043 | K.K.S.R. Senadeera |

**Module:** SQL for Data Science  
**Institution:** General Sir John Kotelawala Defence University, Sri Lanka  
**Faculty:** Management, Social Science & Humanities — Department of Languages  
**Stream:** BSc in Applied Data Science and Communication (Intake 41)  
**Submitted:** 15 December 2024  
**Instructed by:** Mr. Charith de Silva

---

## 📂 Dataset

- **Source:** [data.gov.au (beta)](https://data.gov.au)
- **Records:** 99,916
- **Coverage:** 2020–2024

### Columns

| Column | Description |
|---|---|
| `Reported_Date` | Date the crime was reported |
| `Suburb_Incident` | Suburb where the incident occurred |
| `Postcode_Incident` | Postcode of the incident location |
| `Offence_Level_1_Description` | High-level offence category |
| `Offence_Level_2_Description` | Subcategory of the offence |
| `Offence_Level_3_Description` | Detailed offence description |
| `Offence_Count` | Number of occurrences per record |

---

## 🛠️ Tech Stack

| Tool | Purpose |
|---|---|
| **SQL Server (SSMS)** | Database creation, data import, cleaning |
| **Power BI Desktop** | Data modelling, DAX measures, dashboard |
| **DAX (Data Analysis Expressions)** | Custom KPI calculations |
| **Microsoft Excel / CSV** | Source data format |

---

## ⚙️ Methodology

### 1. Database Setup (SQL Server)
- Created a new database: `Crime Statistics New`
- Imported the CSV flat file using the SSMS Import Flat File wizard
- Defined appropriate data types for all columns:
  - `Reported_Date` → `date`
  - `Suburb_Incident` → `nvarchar(50)`
  - `Postcode_Incident` → `smallint`
  - `Offence_Level_1/2/3_Description` → `nvarchar(50)`
  - `Offence_Count` → `tinyint`

### 2. SQL Data Cleaning
The following cleaning operations were applied via SQL queries:

| Step | Operation |
|---|---|
| 1 | Remove leading/trailing whitespace |
| 2 | Handle missing postcodes (set to `-1`) |
| 3 | Standardize postcodes (`UPPER` + `REPLACE`) |
| 4 | Remove duplicate rows using CTE + `ROW_NUMBER()` |
| 5 | Validate data types (`ISNUMERIC` checks on `Offence_Count`) |

### 3. Power BI Integration
- Connected SQL Server to Power BI via **Import** mode
- Loaded the `Crime Statistics New` table through the Navigator tab
- Built the data model and created DAX measures

### 4. DAX Measures Created

| Measure | Purpose |
|---|---|
| `TotalOffences` | `SUM` of `Offence_Count` |
| `MonthlyTotalOffences` | Monthly totals using `ALLEXCEPT` by Year and Month |
| `YearlyTotalOffences` | Yearly totals using `ALLEXCEPT` by Year |
| `OffenceGrowth` | Year-over-year growth % using `DATEADD` and `DIVIDE` |
| `PercentOfTotalOffences` | Share of total using `ALL()` |
| `RegionalTotalOffences` | Totals filtered by `Postcode_Incident` |
| `YTDOffences` | Year-to-date cumulative using `TOTALYTD` |

---

## 📊 Dashboard Visuals

| # | Visual Type | Insight |
|---|---|---|
| 1 | **Area Chart** | Total offences over time |
| 2 | **Tree Map** | Offence category breakdown |
| 3 | **Clustered Bar Chart** | Top suburbs by offence count |
| 4 | **Line & Clustered Column Chart** | Yearly growth percentage |
| 5 | **Filled Map** | Regional distribution by postcode |
| 6 | **Stacked Bar Chart** | Yearly offence trends by category |
| 7 | **Donut Chart** | Monthly offence distribution |
| 8 | **Ribbon Chart** | Offence trend comparison across years |

### 🎛️ Interactive Filters (Slicers)
- Year (2023 / 2024)
- Month
- Postcode Incident
- Total Offence Percentage
- Offence Level 2 Description
- Offence Level 3 Description

---

## 🔎 Key Findings

1. **Property offences dominate** — "Offences Against Property" is the most frequently recorded category across all years.
2. **High-crime suburbs identified** — Adelaide, Port Augusta, and Salisbury show the highest offence concentrations.
3. **Temporal peaks** — Certain months show significantly elevated crime rates, useful for resource planning.
4. **Fraud and trespassing** are notable recurring specific offence types (Level 3).
5. **Data gaps** — Some records have missing suburb and postcode fields, which may slightly affect spatial analysis accuracy.

---

## 💡 Recommendations

1. **Enhanced policing** in high-density postcodes identified through the regional analysis.
2. **Public awareness campaigns** targeting the most common offences (fraud, property damage).
3. **Improved reporting mechanisms** to reduce missing geographic data.
4. **Community engagement** programs such as neighbourhood watch schemes.

---

## ⚠️ Limitations

- Missing values in `Suburb_Incident` and `Postcode_Incident` limit spatial accuracy.
- Dataset covers a limited time window (2020–2024) — may not reflect long-term structural trends.
- No socioeconomic context (population density, unemployment, education) to support root-cause analysis.

---

## 🚀 Future Work

- Integrate with socioeconomic datasets (poverty, unemployment, education levels).
- Build **predictive models** to forecast future crime hotspots.
- Extend the dataset to cover a longer time range for longitudinal analysis.
- Develop a **web-based interactive dashboard** for broader public and stakeholder access.

---

## 📁 Repository Structure

```
crime-trends-visualization-powerbi/
│
├── data/
│   └── Crime_Statistics_2020_2024.csv      # Raw dataset (or link to source)
│
├── sql/
│   ├── create_database.sql                 # DB and table setup
│   ├── data_cleaning.sql                   # All cleaning queries
│   └── validation.sql                      # Data type validation
│
├── powerbi/
│   └── CrimeTrendsDashboard.pbix           # Power BI dashboard file
│
├── report/
│   └── Technical_Report.pdf                # Full project report
│
└── README.md
```

---

## 🖼️ Dashboard Preview

> The dashboard titled **"Visualizing Crime Trends and Insights"** consolidates all 8 visuals into a single interactive view, with slicers for drill-down analysis by time, location, and offence category.

---

## 📜 References

- Dataset: [data.gov.au — Crime Statistics](https://data.gov.au)
- Tools: Microsoft SQL Server Management Studio (SSMS), Power BI Desktop
- DAX Documentation: [Microsoft Learn — DAX Reference](https://learn.microsoft.com/en-us/dax/)

---

## 📄 License

This project was completed as part of an academic assignment at the General Sir John Kotelawala Defence University, Sri Lanka. Dataset used is publicly available from the Australian Government open data portal.
