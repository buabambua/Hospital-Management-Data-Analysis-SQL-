-- preview data
SELECT *
FROM patients
LIMIT 5;

-- show a doctor who have an exps more than 5 years
SELECT first_name, last_name, specialization, years_experience
FROM doctors
WHERE years_experience > 5
ORDER BY years_experience DESC;

-- show patient names and doctor name make an appointments
SELECT patients.first_name AS patient_name,
              doctors.first_name AS doctor_name,
			  appointments.appointment_date
FROM appointments
			  JOIN patients ON appointments.patient_id = patients.patient_id
			  JOIN doctors ON appointments.doctor_id = doctors.doctor_id
ORDER BY appointments.appointment_date DESC;

-- summary of total cost and frequency by treatment type
SELECT treatment_type, count(*) AS treatment_count, sum(cost) AS total_cost
FROM treatments
GROUP BY treatment_type
ORDER BY total_cost DESC;

-- sammarize how many times, each of appointments in each typs
SELECT treatment_type, COUNT(appointment_id) AS appointment_count
FROM treatments
GROUP BY treatment_type
ORDER BY appointment_count DESC;

-- revenue for the month (included treatment from billing)
SELECT strftime('%Y-%m',bill_date) AS billing_month,
              sum(amount) as total_revenue
FROM billing
GROUP BY billing_month
ORDER BY billing_month;

-- total revenue from each doctor 
SELECT doctors.first_name || ' ' || doctors.last_name AS doctor_name,
            sum(billing.amount) AS revenue
FROM billing
JOIN treatments ON billing.treatment_id = treatments.treatment_id
JOIN appointments ON treatments.appointment_id = appointments.appointment_id
JOIN doctors ON appointments.doctor_id = doctors.doctor_id
GROUP BY doctor_name
ORDER BY revenue DESC;

-- patien who have the most appointments
SELECT patients.first_name || ' ' || patients.last_name AS patient_name,
              count(*) AS total_appointments
FROM appointments
JOIN patients ON appointments.patient_id = patients.patient_id
GROUP BY patient_name
ORDER BY total_appointments DESC
LIMIT 5;

-- for patients who did appointments but not showing up
SELECT patients.first_name || ' ' || patients.last_name AS patient_name,
              count(*) AS missed
FROM appointments
JOIN patients ON appointments.patient_id = patients.patient_id
WHERE appointments.status = "No-show"
GROUP BY patient_name
ORDER BY missed;

-- KPI income per doctor and time of appointment 
SELECT doctors.first_name || ' ' || doctors.last_name AS doctor_name,
              COUNT(DISTINCT appointments.appointment_id) AS num_appointment,
			  sum(billing.amount) AS total_revenue
FROM billing
JOIN treatments ON billing.treatment_id = treatments.treatment_id
JOIN appointments  ON treatments.appointment_id = appointments.appointment_id
JOIN doctors ON appointments.doctor_id = doctors.doctor_id
GROUP BY doctor_name
ORDER BY total_revenue DESC;
			  
-- view for income per month
CREATE VIEW monthly_revenue AS 
SELECT strftime('%Y-%m', bill_date) AS month,
       SUM(amount) AS total
FROM billing
GROUP BY month;

SELECT * FROM monthly_revenue;

-- view for doctor KPI 
CREATE VIEW doctor_KPIs AS
SELECT doctors.first_name || ' ' || doctors.last_name AS doctor_name,
              COUNT(DISTINCT appointments.appointment_id) AS num_appointment,
			  sum(billing.amount) AS total_revenue
FROM billing
JOIN treatments ON billing.treatment_id = treatments.treatment_id
JOIN appointments  ON treatments.appointment_id = appointments.appointment_id
JOIN doctors ON appointments.doctor_id = doctors.doctor_id
GROUP BY doctor_name
ORDER BY total_revenue;

SELECT * FROM doctor_KPIs;
