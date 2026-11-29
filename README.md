#### UK Healthcare Staffing & Compliance Risk Tracker (SQL + Power BI)

#### Project Overview

An end-to-end relational database and executive Power BI dashboard modeled on UK locum healthcare staffing workflows. Built to identify expiring clinical credentials (Enhanced DBS, Right to Work, GMC/NMC registrations), measure onboarding bottlenecks, and quantify GBP (£) shift revenue at risk across NHS Trusts. 

#### Tools & Skills Used

* **MySQL (DDL, DML, Joins, Conditional Aggregation, DATEDIFF, CASE WHEN, Views)**
* **Power BI Desktop (Data Modeling, Custom DAX Measures (CALCULATE, DIVIDE), Interactive Dashboarding)**
* **Domain Focus:** UK Healthcare Compliance & Workforce Operations (GDPR-compliant synthetic dataset)

#### Key Business Insights

1. **Revenue Leakage:** Expired Right to Work (£1,900) and Expired Enhanced DBS (£1,200) are the primary drivers of blocked locum shifts, with £2,116 in upcoming shifts currently at risk.
2. **Onboarding Bottlenecks:** Agency Nurses take significantly longer to complete compliance onboarding than Locum Doctors, creating placement delays across high-demand specialties (A&E/Trauma and Paediatrics).
3. **Proactive 30-Day Alerting:** Automated SQL views categorize clinician credentials into Expired, Urgent (<= 14 Days), and Warning (15–30 Days) to prevent last-minute NHS shift cancellations.
