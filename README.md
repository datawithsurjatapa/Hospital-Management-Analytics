# 🏥 Hospital-Management-Analytics
Data Analytics Project using Python, PostgreSQL, Power BI, and Claude AI with MCP Integration

## 📌 Project Overview

The Hospital Management Analytics Dashboard is an end-to-end data analytics project developed to analyze hospital operations, patient appointments, doctor performance, treatment activities, and revenue collection.

The project uses Python for data cleaning and preprocessing, PostgreSQL for SQL-based analysis, and Power BI for interactive dashboard development. Claude AI was integrated with Power BI through an MCP server to support selected analytical workflows, particularly DAX measure creation.

The objective is to transform raw hospital data into meaningful insights and support data-driven decision-making.

---

## 📂 About the Dataset

The project consists of five interconnected datasets containing information about different aspects of hospital operations.

| Dataset / Table | Description |
|---|---|
| Patients | Contains patient-related information and demographic details. |
| Doctors | Contains doctor information and medical specializations. |
| Appointments | Contains appointment records, dates, and appointment statuses. |
| Treatments | Contains treatment details and associated costs. |
| Billing | Contains billing records, payment amounts, and payment statuses. |

---

## 🔗 Dataset Source

- **Source:** Kaggle
- **Dataset Name:** Hospital Management Dataset
- **Dataset Link:** (https://www.kaggle.com/datasets/kanakbaghel/hospital-management-dataset)

---

## 🛠️ Tools & Technologies

| Tools & Technologies | Purpose |
|---|---|
| Python (Pandas, NumPy, Matplotlib, Seaborn) | Data loading, cleaning, preprocessing, exploratory data analysis, and visualization. |
| PostgreSQL | Database management, SQL queries, joins, aggregations, and data analysis. |
| Power BI | Data modeling, DAX measures, interactive dashboards, and data visualization. |
| Claude AI + MCP Server | AI-assisted interaction with Power BI and support for selected DAX measure creation and analytical workflows. |

---

## 🔄 Project Workflow

### 1. Data Loading, Cleaning & Preprocessing (Python)

- Imported the five datasets using Pandas.
- Performed initial data inspection and data quality checks.
- Identified missing values and inconsistencies.
- Checked duplicate records and data types.
- Performed data cleaning and preprocessing.
- Prepared the datasets for further SQL analysis.

### 2. PostgreSQL Analysis

Imported the five datasets into PostgreSQL and performed SQL-based analysis using JOINs, aggregate functions, filtering, and grouping to extract meaningful insights from the hospital data.

**Key Analytical Questions:**

1. How many unique patients are there?
2. Which patients are repeat patients?
3. Which patients generate the highest billing?
4. How many appointments are there in each month?
5. What is the distribution of appointment statuses?
6. Which doctors handle the most appointments?
7. Which treatments are performed most frequently?
8. How much revenue is generated each month?

### 3. Dashboard Development (Power BI)

Developed an interactive three-page Power BI dashboard to analyze hospital operations and financial performance.

- Connected and modeled the datasets in Power BI.
- Integrated Claude AI with Power BI through an MCP server to assist with selected DAX measure creation and AI-assisted analytical workflows. 
- Designed interactive KPI cards, charts, and slicers.

---

## 📊 Power BI Dashboard Pages

### Page 1: Executive Overview

Provides a high-level summary of hospital operations and overall performance.

**Dashboard Screenshot:** [View Executive Overview](Dashboard_screenshots/executive_overview.png)

### Page 2: Appointment & Patient Analysis

Focuses on patient visits, appointment trends, and appointment outcomes.

**Dashboard Screenshot:** [View Appointment & Patient Analysis](Dashboard_Screenshots/Appointment_Analysis.png)

### Page 3: Doctor, Treatment & Revenue Analysis

Analyzes doctor performance, treatment activities, and hospital revenue collection.

**Dashboard Screenshot:** [View Doctor, Treatment & Revenue Analysis](Dashboard_Screenshots/Doctor_Treatment_Revenue.png)

---

## 🔍 Key Insights

The analysis revealed several important findings:

- **Appointment Completion:** Out of 200 appointments, 46 were marked as completed, representing a 23% completion rate.
- **Treatment & Billing Records:** All 200 appointments had associated treatment and billing records, including appointments not marked as completed.
- **Revenue Observation:** Approximately 77% of the billed revenue (₹4,27,149) was associated with appointments that were not marked as completed.
- **Revenue Collection:** The overall revenue collection rate was 31.5%.
- **Payment Status:** 35% of the recorded payment amount was associated with failed payment statuses.

These findings highlight potential inconsistencies between appointment completion, treatment records, and billing activities. They also indicate opportunities to improve payment collection and operational monitoring. The association between billing and non-completed appointments should be investigated further and should not automatically be interpreted as revenue loss.

---

## 📁 Project Structure

```text
Hospital-Management-Analytics/
│
├── Dashboard_Screenshots/
│   ├── Executive_Overview.png
│   ├── Appointment_Analysis.png
│   └── Doctor_Treatment_Revenue.png
│
├── Raw_Datasets/
│   ├── patients.csv
│   ├── doctors.csv
│   ├── appointments.csv
│   ├── treatments.csv
│   └── billing.csv
│
├── Hospital_Management_Analytics_Dashboard.pdf
│
├── Hospital_Management_Analytics_SQL.sql
│
├── Hospital_Management_Python_Analysis.ipynb
│
└── README.md
```

---

## 👩‍💻 Author

**Suryatapa Mukherjee**

Aspiring Data Analyst | Python | SQL | PostgreSQL | Power BI | Excel

---

## 🤝 Support

If you find this project interesting or useful, feel free to explore the repository and share your feedback.

⭐ If you like this project, don't forget to give this repository a star!
to explore the repository and share your feedback.

**Open to opportunities in Data Analytics, Business Intelligence, and Healthcare Analytics.**
