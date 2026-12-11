/*
=================================================================
PROJECT TITLE: HEART DISEASE DATA ANALYSIS
DATABASE: ORACLE APEX
DATA SOURCE: UCI MACHINE LEARNING REPOSITORY
DATASET: PROCESSED CLEVELAND HEART DISEASE DATASET

PROJECT OBJECTIVES:
1. Create a relational database using Oracle SQL.
2. Import the Cleveland heart disease CSV dataset.
3. Create two related database tables.
4. Clean and organise the imported data.
5. Perform analytical queries to answer research questions.
6. Export query results for research documentation.

DATASET INFORMATION:
The dataset contains 303 patient records and 14 attributes.
The diagnosis variable NUM ranges from 0 to 4.
NUM = 0 indicates no diagnosed heart disease.
NUM = 1, 2, 3 or 4 indicates heart disease.

=================================================================
*/


/*
=================================================================
SECTION 1: CREATE STAGING TABLE
=================================================================

PURPOSE:
The staging table temporarily stores the original CSV data.
VARCHAR2 is used because the CSV contains '?' values
representing missing observations.

IMPORTANT:
Create this table before importing the CSV through
Oracle APEX Data Workshop.
=================================================================
*/

CREATE TABLE heart_staging (
    source_row NUMBER GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,
    age VARCHAR2(20),
    sex VARCHAR2(20),
    cp VARCHAR2(20),
    trestbps VARCHAR2(20),
    chol VARCHAR2(20),
    fbs VARCHAR2(20),
    restecg VARCHAR2(20),
    thalach VARCHAR2(20),
    exang VARCHAR2(20),
    oldpeak VARCHAR2(20),
    slope VARCHAR2(20),
    ca VARCHAR2(20),
    thal VARCHAR2(20),
    num VARCHAR2(20)
);


/*
=================================================================
CSV IMPORT INSTRUCTION
=================================================================

After creating HEART_STAGING:

1. Open SQL Workshop.
2. Select Utilities.
3. Select Data Workshop.
4. Choose Load Data.
5. Upload cleveland_heart_disease.csv.
6. Select HEART_STAGING as the existing table.
7. Map the 14 CSV columns to the corresponding columns.
8. Do not map SOURCE_ROW; Oracle generates it automatically.
9. Complete the import.

The CSV should contain column headings.
=================================================================
*/


/*
=================================================================
SECTION 2: CREATE PATIENTS TABLE
=================================================================

PURPOSE:
Stores patient demographic information.

PRIMARY KEY:
PATIENT_ID uniquely identifies each patient.
=================================================================
*/

CREATE TABLE patients (
    patient_id NUMBER GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,
    source_row NUMBER UNIQUE,
    age NUMBER(3),
    sex NUMBER(1)
);


/*
=================================================================
SECTION 3: CREATE CLINICAL_DATA TABLE
=================================================================

PURPOSE:
Stores clinical measurements and heart disease diagnosis.

PRIMARY KEY:
CLINICAL_ID uniquely identifies each clinical record.

FOREIGN KEY:
PATIENT_ID connects clinical records to PATIENTS.

RELATIONSHIP:
One patient has one clinical record in this dataset.
=================================================================
*/

CREATE TABLE clinical_data (
    clinical_id NUMBER GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    patient_id NUMBER UNIQUE,

    cp NUMBER(1),
    trestbps NUMBER(3),
    chol NUMBER(4),
    fbs NUMBER(1),
    restecg NUMBER(1),
    thalach NUMBER(3),
    exang NUMBER(1),
    oldpeak NUMBER(4,2),
    slope NUMBER(1),
    ca NUMBER(1),
    thal NUMBER(2),
    num NUMBER(1),

    CONSTRAINT fk_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id)
);
/*
=================================================================
SECTION 4: INSERT PATIENT DEMOGRAPHIC INFORMATION
=================================================================

RESEARCH PURPOSE:
Transfer patient age and sex into the PATIENTS table.

DATA CLEANING:
NULLIF converts '?' into NULL.
TO_NUMBER converts valid text values into numbers.
=================================================================
*/

INSERT INTO patients (
    source_row,
    age,
    sex
)
SELECT
    source_row,
    TO_NUMBER(NULLIF(TRIM(age), '?')),
    TO_NUMBER(NULLIF(TRIM(sex), '?'))
FROM heart_staging;


/*
=================================================================
SECTION 5: INSERT CLINICAL INFORMATION
=================================================================

RESEARCH PURPOSE:
Transfer clinical measurements into CLINICAL_DATA.

JOIN:
The SOURCE_ROW column connects the original staging
record with its corresponding patient record.

DATA CLEANING:
Missing values represented by '?' are converted to NULL.
=================================================================
*/

INSERT INTO clinical_data (
    patient_id,
    cp,
    trestbps,
    chol,
    fbs,
    restecg,
    thalach,
    exang,
    oldpeak,
    slope,
    ca,
    thal,
    num
)
SELECT
    p.patient_id,

    TO_NUMBER(NULLIF(TRIM(s.cp), '?')),
    TO_NUMBER(NULLIF(TRIM(s.trestbps), '?')),
    TO_NUMBER(NULLIF(TRIM(s.chol), '?')),
    TO_NUMBER(NULLIF(TRIM(s.fbs), '?')),
    TO_NUMBER(NULLIF(TRIM(s.restecg), '?')),
    TO_NUMBER(NULLIF(TRIM(s.thalach), '?')),
    TO_NUMBER(NULLIF(TRIM(s.exang), '?')),
    TO_NUMBER(NULLIF(TRIM(s.oldpeak), '?')),
    TO_NUMBER(NULLIF(TRIM(s.slope), '?')),
    TO_NUMBER(NULLIF(TRIM(s.ca), '?')),
    TO_NUMBER(NULLIF(TRIM(s.thal), '?')),
    TO_NUMBER(NULLIF(TRIM(s.num), '?'))

FROM heart_staging s

INNER JOIN patients p
    ON s.source_row = p.source_row;


/*
SAVE THE INSERTED RECORDS
*/

COMMIT;


/*
=================================================================
SECTION 6: VERIFY IMPORTED DATA
=================================================================

PURPOSE:
Check whether the records were transferred successfully.
=================================================================
*/

SELECT
    COUNT(*) AS total_staging_records
FROM heart_staging;


SELECT
    COUNT(*) AS total_patients
FROM patients;


SELECT
    COUNT(*) AS total_clinical_records
FROM clinical_data;


/*
DISPLAY SAMPLE PATIENT RECORDS
*/

SELECT *
FROM patients
FETCH FIRST 10 ROWS ONLY;


/*
DISPLAY SAMPLE CLINICAL RECORDS
*/

SELECT *
FROM clinical_data
FETCH FIRST 10 ROWS ONLY;
/*
=================================================================
SECTION 7: ANALYTICAL QUERY 1
RESEARCH QUESTION:
What is the average age of patients in the dataset?

SQL CONCEPTS:
SELECT, COUNT, AVG, WHERE.

PURPOSE:
Determine the number of patients and their average age.
=================================================================
*/

SELECT
    COUNT(*) AS total_patients,
    ROUND(AVG(age), 2) AS average_age

FROM patients

WHERE age IS NOT NULL;


/*
=================================================================
SECTION 8: ANALYTICAL QUERY 2
RESEARCH QUESTION:
What is the gender distribution of patients?

SQL CONCEPTS:
SELECT, COUNT, GROUP BY, ORDER BY.

PURPOSE:
Count male and female patients.
=================================================================
*/

SELECT
    CASE
        WHEN sex = 1 THEN 'Male'
        WHEN sex = 0 THEN 'Female'
        ELSE 'Unknown'
    END AS gender,

    COUNT(*) AS patient_count

FROM patients

GROUP BY sex

ORDER BY patient_count DESC;


/*
=================================================================
SECTION 9: ANALYTICAL QUERY 3
RESEARCH QUESTION:
Which age groups have the highest number of
patients diagnosed with heart disease?

SQL CONCEPTS:
SELECT, INNER JOIN, WHERE, COUNT, GROUP BY, ORDER BY.

PURPOSE:
Compare diagnosed heart disease cases across age groups.

MULTI-TABLE JOIN: PATIENTS + CLINICAL_DATA.
=================================================================
*/

SELECT
    age_group,
    COUNT(*) AS diagnosed_patients

FROM (
    SELECT
        CASE
            WHEN p.age < 40 THEN 'Under 40'
            WHEN p.age BETWEEN 40 AND 49 THEN '40-49'
            WHEN p.age BETWEEN 50 AND 59 THEN '50-59'
            WHEN p.age BETWEEN 60 AND 69 THEN '60-69'
            ELSE '70 and above'
        END AS age_group

    FROM patients p

    INNER JOIN clinical_data c
        ON p.patient_id = c.patient_id

    WHERE c.num > 0
)

GROUP BY age_group

ORDER BY diagnosed_patients DESC;


/*
=================================================================
SECTION 10: ANALYTICAL QUERY 4
RESEARCH QUESTION:
How does average cholesterol differ between patients
with and without heart disease?

SQL CONCEPTS:
SELECT, INNER JOIN, AVG, COUNT, GROUP BY, WHERE.

PURPOSE:
Compare average cholesterol levels according to diagnosis.

MULTI-TABLE JOIN: PATIENTS + CLINICAL_DATA.
=================================================================
*/

SELECT
    diagnosis,
    COUNT(*) AS patient_count,
    ROUND(AVG(chol), 2) AS average_cholesterol

FROM (
    SELECT
        CASE
            WHEN c.num = 0 THEN 'No Heart Disease'
            ELSE 'Heart Disease'
        END AS diagnosis,

        c.chol

    FROM patients p

    INNER JOIN clinical_data c
        ON p.patient_id = c.patient_id

    WHERE c.num IS NOT NULL
      AND c.chol IS NOT NULL
)

GROUP BY diagnosis

ORDER BY average_cholesterol DESC;


/*
=================================================================
SECTION 11: ANALYTICAL QUERY 5
RESEARCH QUESTION:
Which chest pain categories have more than
20 patients diagnosed with heart disease?

SQL CONCEPTS:
SELECT, WHERE, COUNT, GROUP BY, HAVING, ORDER BY.

PURPOSE:
Identify chest pain categories with higher
numbers of diagnosed patients.
=================================================================
*/

SELECT
    cp AS chest_pain_type,
    COUNT(*) AS diagnosed_patients

FROM clinical_data

WHERE num > 0

GROUP BY cp

HAVING COUNT(*) > 20

ORDER BY diagnosed_patients DESC;


/*
=================================================================
SECTION 12: ANALYTICAL QUERY 6
RESEARCH QUESTION:
What is the average maximum heart rate among
patients with and without heart disease?

SQL CONCEPTS:
SELECT, AVG, GROUP BY, WHERE, ORDER BY.

PURPOSE:
Compare average maximum heart rate by diagnosis.
=================================================================
*/

SELECT
    diagnosis,
    ROUND(AVG(thalach), 2) AS average_heart_rate

FROM (
    SELECT
        CASE
            WHEN num = 0 THEN 'No Heart Disease'
            ELSE 'Heart Disease'
        END AS diagnosis,

        thalach

    FROM clinical_data

    WHERE num IS NOT NULL
      AND thalach IS NOT NULL
)

GROUP BY diagnosis

ORDER BY average_heart_rate DESC;


/*
=================================================================
SECTION 13: ANALYTICAL QUERY 7
RESEARCH QUESTION:
What is the total cholesterol recorded for patients
with and without heart disease?

SQL CONCEPTS:
SELECT, SUM, COUNT, GROUP BY, WHERE, ORDER BY.

PURPOSE:
Calculate total recorded cholesterol for each
diagnosis category.
=================================================================
*/

SELECT
    diagnosis,
    COUNT(*) AS patient_count,
    SUM(chol) AS total_cholesterol

FROM (
    SELECT
        CASE
            WHEN num = 0 THEN 'No Heart Disease'
            ELSE 'Heart Disease'
        END AS diagnosis,

        chol

    FROM clinical_data

    WHERE num IS NOT NULL
      AND chol IS NOT NULL
)

GROUP BY diagnosis

ORDER BY total_cholesterol DESC;
/*
=================================================================
SECTION 14: VERIFY TABLE RELATIONSHIP
=================================================================

PURPOSE:
Display patient demographic information alongside
clinical measurements to verify the foreign key relationship.
=================================================================
*/

SELECT
    p.patient_id,
    p.age,
    p.sex,
    c.cp AS chest_pain_type,
    c.chol AS cholesterol,
    c.thalach AS maximum_heart_rate,
    c.num AS heart_disease_diagnosis

FROM patients p

INNER JOIN clinical_data c
    ON p.patient_id = c.patient_id

ORDER BY p.patient_id

FETCH FIRST 20 ROWS ONLY;


/*
=================================================================
SECTION 15: CHECK MISSING VALUES
=================================================================

PURPOSE:
Identify missing cholesterol and age observations.
=================================================================
*/

SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN chol IS NULL THEN 1 ELSE 0 END)
        AS missing_cholesterol,
    SUM(CASE WHEN thalach IS NULL THEN 1 ELSE 0 END)
        AS missing_heart_rate

FROM clinical_data;


/*
=================================================================
END OF HEART DISEASE DATA ANALYSIS PROJECT
=================================================================
*/