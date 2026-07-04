# 🏥 Hospital Readmission Analytics Dashboard

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-336791?style=flat&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/PowerBI-Dashboard-F2C811?style=flat&logo=powerbi&logoColor=black)
![Python](https://img.shields.io/badge/Python-3.11-3776AB?style=flat&logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Advanced-CC2927?style=flat)
![Dataset](https://img.shields.io/badge/Dataset-100K%20Records-brightgreen?style=flat)

---

## 📌 Project Overview

A full-stack healthcare analytics project that simulates a real hospital environment. Built on **100,000 admission records across 30,000 unique patients**, this project measures 30/60/90-day readmission rates, benchmarks physician performance, segments patient risk, and visualizes financial impact — exactly the kind of reporting used by hospital operations teams and health insurers.

---

## 🛠️ Tech Stack

| Layer | Tool | Purpose |
|-------|------|---------|
| **Data Generation** | Python 3.11 | Synthetic 100K dataset with realistic distributions |
| **Database** | PostgreSQL 15 | Schema design, indexing, all analytical queries |
| **Analytics** | SQL (CTEs, Window Functions, Subqueries) | Business logic & KPI computation |
| **Visualization** | Power BI (Desktop + Service) | 2-page interactive dashboard |
| **Version Control** | Git + GitHub | Code, SQL scripts, dataset |

---

## 📊 Dataset Schema

**Table:** `hospital_readmissions`  
**Rows:** 100,000 | **Patients:** 30,000 | **Date Range:** Jan 2021 – Jun 2024

| Column | Type | Description |
|--------|------|-------------|
| `admission_id` | VARCHAR(10) | Primary Key |
| `patient_id` | VARCHAR(9) | Patient identifier |
| `age` | INTEGER | Age at admission |
| `gender` | CHAR(1) | M / F |
| `insurance_type` | VARCHAR(20) | Medicare, Medicaid, Private, Self-Pay, Government |
| `diagnosis_code` | VARCHAR(5) | ICD-10 code |
| `diagnosis_name` | VARCHAR(60) | Diagnosis label |
| `ward` | VARCHAR(30) | Hospital ward |
| `physician_id` | VARCHAR(6) | Treating physician |
| `admission_date` | DATE | Admission date |
| `discharge_date` | DATE | Discharge date |
| `length_of_stay` | INTEGER | Days in hospital |
| `discharge_disposition` | VARCHAR(20) | Home / SNF / Expired / AMA |
| `severity_score` | INTEGER | 1 (low) – 4 (critical) |
| `readmitted_30` | SMALLINT | 1 = readmitted within 30 days |
| `readmitted_60` | SMALLINT | 1 = readmitted within 60 days |
| `readmitted_90` | SMALLINT | 1 = readmitted within 90 days |
| `total_charges` | DECIMAL(12,2) | Billed amount (USD) |
| `visit_number` | INTEGER | Sequential visit count per patient |

---

## 🔑 Key Performance Indicators (KPIs)

| KPI | Value | Benchmark |
|-----|-------|-----------|
| **Total Admissions** | 100,000 | — |
| **30-Day Readmission Rate** | 15.5% | Target < 15% |
| **60-Day Readmission Rate** | 31.0% | Target < 22% |
| **90-Day Readmission Rate** | 46.1% | Target < 28% |
| **Average Length of Stay** | 5.6 days | Target < 7 days |
| **Average Total Charges** | $78,000 | Benchmark |
| **Highest-Risk Diagnosis** | Cerebral Infarction (16.61%) | — |
| **Highest-Risk Ward** | Oncology (16.0%) | — |
| **Highest-Risk Physician** | DR0117 (+4.99% above avg) | — |
| **Highest Avg Charges Combo** | CKD + Cardiology ($82,449) | — |

---

## 🔍 SQL Queries Used

### Category Breakdown

| Category | Queries | Key Techniques |
|----------|---------|----------------|
| Basic SELECT | Q1–Q6 | WHERE, DISTINCT, AND, ORDER BY, LIMIT |
| Aggregations | Q7–Q10 | GROUP BY, HAVING, COUNT, SUM, AVG, ROUND |
| Joins | Q11–Q13 | CROSS JOIN, SELF JOIN, LEFT JOIN, IS NULL |
| CTEs | Q14–Q16 | WITH clause, chained CTEs, DATE_TRUNC |
| Window Functions | Q17–Q22 | RANK, PARTITION BY, LAG, LEAD, NTILE, Rolling AVG |
| Advanced | Q23–Q30 | Cohort analysis, MoM change, Physician Scorecard |

### Highlighted Query Outcomes

```sql
-- Overall 30/60/90-day readmission rates
SELECT
    ROUND(100.0 * SUM(readmitted_30) / COUNT(*), 2) AS rate_30d_pct,  -- 15.53%
    ROUND(100.0 * SUM(readmitted_60) / COUNT(*), 2) AS rate_60d_pct,  -- 31.0%
    ROUND(100.0 * SUM(readmitted_90) / COUNT(*), 2) AS rate_90d_pct   -- 46.1%
FROM hospital_readmissions;

-- Top diagnosis by readmission rate
-- Cerebral Infarction: 16.61% | Sepsis: 16.15% | Respiratory Failure: 16.06%

-- Top physician above hospital avg (DR0117: +4.99% above 15.53% avg)

-- Most expensive combo: CKD + Cardiology = $82,449 avg charges
```

---

## 🎯 Actions Performed

1. **Designed** a normalized PostgreSQL schema with 19 columns, PK/FK constraints, and performance indexes on `patient_id`, `physician_id`, `admission_date`, `diagnosis_code`
2. **Generated** 100,000 realistic synthetic records using Python with ICD-10 codes, realistic LOS distributions, severity scoring, and multi-visit patient journeys
3. **Wrote analytical SQL queries** progressing from basic SELECT to advanced cohort analysis, window functions, and multi-CTE physician scorecards
4. **Detected** urgent readmissions (gap < 7 days post-discharge) using LAG() window functions
5. **Built** a 2-page Power BI dashboard with 12+ visuals, 5 slicers, and DAX measures for all KPIs
6. **Benchmarked** 200 physicians against the hospital average using CROSS JOIN + CTE patterns
7. **Segmented** patients into Low / Medium / High / Critical risk tiers using multi-factor CASE scoring

---

## 📈 Dashboard Pages

**Page 1 — Overview**
- KPI Cards: Total Admissions, Avg Charges, Avg LOS, 30/60/90-day rates
- Readmission by Diagnosis (horizontal bar)
- Readmission Trend by Month (line chart)
- Gender Breakdown (donut)
- Readmission by Ward (bar)

**Page 2 — Physician & Risk Analysis**
- Top 5 High-Risk Physicians (bar)
- Insurance vs Readmission Rate (bar)
- Charges by Diagnosis (treemap)
- Age Band vs Readmission (bar)

**Slicers:** Gender · Insurance Type · Diagnosis · Ward · Year Range

---

## 💡 Key Insights from the Data

- **Cerebral Infarction** has the highest 30-day readmission rate at **16.61%**, followed by Sepsis (16.15%) and Respiratory Failure (16.06%)
- **Oncology ward** leads readmissions at **16.0%**, suggesting need for stronger post-discharge protocols
- **DR0117** is **4.99 percentage points above** the hospital average — the highest outlier among 200 physicians
- **Government insurance** patients show the highest readmission rate (16.0%) vs Medicare (15.0%)
- **Peak readmissions** occurred in **March** (1,554 cases), indicating seasonal demand spikes
- **CKD + Cardiology** combination is the costliest at **$82,449 average charges** per admission

---

## 👤 Author

**Gagan Dhanapune**  
B.E. Information Technology | Savitribai Phule Pune University  
📧 [LinkedIn](https://linkedin.com/in/gagan-dhanapune) | 🐙 [GitHub](https://github.com/gagan8605)
