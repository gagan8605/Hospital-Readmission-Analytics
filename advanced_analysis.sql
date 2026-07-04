SELECT diagnosis_name, COUNT(*) , SUM(readmitted_30) , ROUND(100.0 * SUM(readmitted_30)/ COUNT(*),2) as rate_30d_pct 
FROM hospital_readmissions GROUP BY diagnosis_name HAVING COUNT(*) > 500 ORDER BY rate_30d_pct DESC ;

-- "Cerebral Infarction"	4986	828	16.61
-- "Sepsis"	5029	812	16.15
-- "Respiratory Failure"	4962	797	16.06
-- "Diverticular Disease"	5042	802	15.91
-- "Lung Cancer"	4862	773	15.90
-- "Depression"	4791	758	15.82
-- "UTI"	5104	802	15.71
-- "Atrial Fibrillation"	4997	783	15.67
-- "COPD"	5071	793	15.64
-- "GI Bleeding"	4853	758	15.62
-- "Electrolyte Imbalance"	5079	782	15.40
-- "Chemotherapy"	4990	768	15.39
-- "Heart Failure"	5087	782	15.37
-- "Back Pain"	4981	764	15.34
-- "Hypertension"	4987	764	15.32
-- "Alzheimers"	5036	770	15.29
-- "Pneumonia"	5093	775	15.22
-- "Acute MI"	5019	753	15.00
-- "Chronic Kidney Disease"	5005	735	14.69
-- "Type 2 Diabetes"	5026	729	14.50

SELECT
    insurance_type,
    COUNT(*)                              AS admissions,
    ROUND(AVG(total_charges), 2)          AS avg_charges,
    ROUND(SUM(total_charges), 2)          AS total_charges
FROM   hospital_readmissions
GROUP  BY insurance_type
ORDER  BY total_charges DESC;

-- "Medicaid"	20372	77727.35	1583461614.46
-- "Self-Pay"	20061	77844.05	1561629533.22
-- "Medicare"	20004	77533.42	1550978584.37
-- "Government"	19781	77971.69	1542357920.57
-- "Private"	19782	77744.95	1537950634.38


-- Step 1: Build physician stats
WITH physician_stats AS (
    SELECT
        physician_id,
        COUNT(*)                                         AS total_admissions,
        ROUND(100.0 * SUM(readmitted_30) / COUNT(*), 2) AS rate_30d
    FROM   hospital_readmissions
    GROUP  BY physician_id
),
-- Step 2: Compute hospital-wide average
hospital_avg AS (
    SELECT ROUND(100.0 * SUM(readmitted_30) / COUNT(*), 2) AS avg_rate
    FROM   hospital_readmissions
)
SELECT
    p.physician_id,
    p.total_admissions,
    p.rate_30d                            AS physician_rate,
    h.avg_rate                            AS hospital_avg_rate,
    ROUND(p.rate_30d - h.avg_rate, 2)     AS diff_from_avg
FROM   physician_stats p
CROSS JOIN hospital_avg h
ORDER  BY diff_from_avg DESC
LIMIT  20;
-- "DR0117"	502	20.52	15.53	4.99
-- "DR0153"	555	20.18	15.53	4.65
-- "DR0184"	495	19.80	15.53	4.27
-- "DR0094"	502	19.12	15.53	3.59
-- "DR0011"	509	19.06	15.53	3.53
-- "DR0146"	501	18.96	15.53	3.43
-- "DR0108"	483	18.63	15.53	3.10
-- "DR0139"	503	18.49	15.53	2.96
-- "DR0018"	505	18.22	15.53	2.69
-- "DR0067"	502	18.13	15.53	2.60
-- "DR0113"	469	18.12	15.53	2.59
-- "DR0125"	493	18.05	15.53	2.52
-- "DR0070"	506	17.79	15.53	2.26
-- "DR0102"	450	17.78	15.53	2.25
-- "DR0176"	473	17.76	15.53	2.23
-- "DR0169"	513	17.74	15.53	2.21
-- "DR0182"	519	17.73	15.53	2.20
-- "DR0021"	529	17.58	15.53	2.05
-- "DR0159"	541	17.56	15.53	2.03
-- "DR0095"	528	17.42	15.53	1.89

WITH physician_summary AS (
    SELECT
        physician_id,
        ward                                             AS primary_ward,
        COUNT(*)                                         AS total_patients,
        SUM(readmitted_30)                               AS readmitted_count,
        ROUND(100.0 * SUM(readmitted_30) / COUNT(*), 2) AS readmit_rate_pct
    FROM   hospital_readmissions
    GROUP  BY physician_id, ward
),
ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY physician_id ORDER BY total_patients DESC) AS rn
    FROM   physician_summary
)
SELECT physician_id, primary_ward, total_patients,
       readmitted_count, readmit_rate_pct
FROM   ranked
WHERE  rn = 1                          -- Pick each physician's dominant ward
ORDER  BY readmit_rate_pct DESC
LIMIT  10;

-- "DR0106"	"Oncology"	58	16	27.59
-- "DR0108"	"ICU"	61	16	26.23
-- "DR0021"	"Emergency"	66	17	25.76
-- "DR0128"	"Nephrology"	59	15	25.42
-- "DR0093"	"Orthopedics"	59	15	25.42
-- "DR0058"	"Cardiology"	60	15	25.00
-- "DR0132"	"Orthopedics"	61	15	24.59
-- "DR0072"	"Oncology"	57	14	24.56
-- "DR0117"	"Oncology"	59	14	23.73
-- "DR0023"	"Orthopedics"	56	13	23.21

SELECT
    diagnosis_name,
    ward,
    COUNT(*)                        AS admissions,
    ROUND(AVG(total_charges), 2)    AS avg_charges,
    ROUND(SUM(total_charges), 2)    AS total_revenue,
    ROUND(100.0 * SUM(readmitted_30) / COUNT(*), 2) AS readmit_rate
FROM   hospital_readmissions
GROUP  BY diagnosis_name, ward
HAVING COUNT(*) >= 100
ORDER  BY avg_charges DESC
LIMIT  5;

-- "Chronic Kidney Disease"	"Cardiology"	517	82449.07	42626167.39	15.28
-- "Acute MI"	"Emergency"	486	82122.94	39911750.20	14.81
-- "Hypertension"	"Orthopedics"	508	81599.46	41452526.63	16.34
-- "Chemotherapy"	"General Medicine"	510	81565.33	41598316.87	15.69
-- "Chemotherapy"	"Gastroenterology"	475	81059.26	38503150.44	13.89
