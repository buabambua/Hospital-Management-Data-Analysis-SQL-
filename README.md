# Hospital Management Data Analysis (SQL)
This project analyzes simulated hospital management data to derive Business Insights and measure key KPIs across various dimensions. SQL is utilized for data manipulation and processing.

# Project Overview
Analyzes the relationships between patients, appointments, treatments, and revenue to assist hospital management in resource allocation and service improvement.

# Database Structure
The database consists of 5 interconnected tables:

- Patients: Basic patient demographic information.
- Doctors: List of medical staff and their specializations.
- Appointments: Records of appointments and their statuses (e.g., Scheduled, Completed, No-show).
- Treatments: Details of medical treatments provided during each appointment.
- Billing: Financial records and payment totals.

# Key Insights & Features
In this project, I developed queries to address key business questions:
- Revenue Analysis: Analyzed total monthly revenue using strftime and SUM to track growth trends.
- Doctor Performance (KPI): Measured individual doctor performance based on the number of unique appointments (COUNT DISTINCT) and total revenue generated.
- Patient Reliability: Tracked the "No-show" rate to provide data-driven insights for improving appointment reminder systems.
- Data View: Created a VIEW to simplify monthly revenue reporting for recurring use.
