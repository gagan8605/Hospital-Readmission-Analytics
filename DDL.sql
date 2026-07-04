CREATE TABLE hospital_readmissions (
    admission_id        VARCHAR(10)     PRIMARY KEY,
    patient_id          VARCHAR(9)      NOT NULL,
    age                 INTEGER         NOT NULL,
    gender              CHAR(1)         NOT NULL,
    insurance_type      VARCHAR(20),
    diagnosis_code      VARCHAR(5),
    diagnosis_name      VARCHAR(60),
    ward                VARCHAR(30),
    physician_id        VARCHAR(6),
    admission_date      DATE            NOT NULL,
    discharge_date      DATE            NOT NULL,
    length_of_stay      INTEGER,
    discharge_disposition VARCHAR(20),
    severity_score      INTEGER         CHECK (severity_score BETWEEN 1 AND 4),
    readmitted_30       SMALLINT        DEFAULT 0,
    readmitted_60       SMALLINT        DEFAULT 0,
    readmitted_90       SMALLINT        DEFAULT 0,
    total_charges       DECIMAL(12,2),
    visit_number        INTEGER         DEFAULT 1
);


-- Useful indexes for performance
CREATE INDEX idx_adm_patient    ON hospital_readmissions(patient_id);
CREATE INDEX idx_adm_physician  ON hospital_readmissions(physician_id);
CREATE INDEX idx_adm_date       ON hospital_readmissions(admission_date);
CREATE INDEX idx_adm_diagnosis  ON hospital_readmissions(diagnosis_code);


SELECT * FROM hospital_readmissions ;