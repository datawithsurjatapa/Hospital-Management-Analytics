
SELECT * FROM appointments;
SELECT * FROM billing;
SELECT * FROM doctors;
SELECT * FROM patients;
SELECT * FROM treatments;

--How many unique patients are there?
SELECT
    COUNT(DISTINCT patient_id) AS unique_patients
FROM patients;
--Which patients are repeat patients?
SELECT
    p.patient_id,
    p.first_name,
    COUNT(a.appointment_id) AS appointment_count
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY
    p.patient_id,
    p.first_name
HAVING COUNT(a.appointment_id) > 1
ORDER BY appointment_count DESC;

--Which patients generate the highest billing?
SELECT
    p.patient_id,
    p.first_name,
    ROUND(SUM(b.amount)::numeric, 2) AS total_billing
FROM patients p
JOIN billing  b
    ON p.patient_id = b.patient_id
GROUP BY
    p.patient_id,
    p.first_name
ORDER BY total_billing DESC
LIMIT 10;
--Appointment Analysis
--How many appointments are there each month?
SELECT
    TO_CHAR(appointment_date,'Month') AS month_name,
    COUNT(*) AS total_appointments
FROM appointments
GROUP BY TO_CHAR(appointment_date,'Month'),
         Extract(MONTH FROM appointment_date)
ORDER BY Extract(MONTH FROM appointment_date);

--What is the distribution of appointment statuses?
SELECT
    status,
    COUNT(*) AS appointment_count
FROM appointments
GROUP BY status
ORDER BY appointment_count DESC;

--Doctor Analysis
--Which doctors handle the most appointments?
SELECT
    d.doctor_id,
    d.first_name,
    COUNT(a.appointment_id) AS total_appointments
FROM doctors d
JOIN appointments a
    ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id,
    d.first_name
ORDER BY total_appointments DESC;
--How many unique patients does each doctor handle?
SELECT
    d.doctor_id,
    d.first_name,
    COUNT(DISTINCT a.patient_id) AS unique_patients
FROM doctors d
JOIN appointments a
    ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id,
    d.first_name
ORDER BY unique_patients DESC;

--Treatment Analysis
--Which treatments are performed most frequently?
SELECT
    treatment_type,
    COUNT(*) AS treatment_count
FROM treatments
GROUP BY treatment_type
ORDER BY treatment_count DESC;
--How does treatment volume change month by month?
SELECT
    DATE_TRUNC('month', a.appointment_date) AS month,
    COUNT(t.treatment_id) AS treatment_count
FROM appointments a
JOIN treatments t
    ON a.appointment_id = t.appointment_id
GROUP BY DATE_TRUNC('month', a.appointment_date)
ORDER BY month;

--Revenue Analysis
--How much revenue is generated each month?
SELECT
    DATE_TRUNC('month', bill_date) AS month,
    ROUND(SUM(amount)::numeric, 2) AS total_revenue
FROM billing
GROUP BY DATE_TRUNC('month', bill_date)
ORDER BY month;
























