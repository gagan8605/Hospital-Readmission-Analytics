SELECT * FROM hospital_readmissions LIMIT 10;

SELECT COUNT(*) FROM hospital_readmissions;

SELECT DISTINCT ward FROM hospital_readmissions ORDER BY ward ; -- 10 

SELECT admission_id, patient_id, diagnosis_name,
       admission_date, readmitted_30
FROM hospital_readmissions WHERE readmitted_30 = 1 ORDER BY admission_date DESC; 



SELECT admission_id, patient_id, ward, diagnosis_name,
       length_of_stay, total_charges
FROM hospital_readmissions WHERE length_of_stay > 14 ORDER BY length_of_stay DESC ;


