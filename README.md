# SQL-Project
🏥 Hospital Data Analysis using PostgreSQL

📌 Project Overview
This project focuses on analyzing hospital data using **PostgreSQL**. The dataset contains information about hospitals, departments, doctors, patients, admission/discharge dates, and medical expenses.
The goal of this project is to perform **SQL-based data analysis** to extract meaningful insights that can help understand patient flow, hospital performance, and expense trends.

🛠️ Technologies Used
* **PostgreSQL**
* **SQL**
* **CSV Data Import**

🗂️ Database Schema

The project uses a single table named `Hospitals` with the following structure:
sql
CREATE TABLE Hospitals (
    Hospital_Name VARCHAR(100),
    Location VARCHAR(50),
    Department VARCHAR(100),
    Doctors_Count INT,
    Patients_Count INT,
    Admission_Date DATE,
    Discharge_Date DATE,
    Medical_Expenses NUMERIC(10,2)
);
```
📥 Data Import
Hospital data was imported directly from a CSV file using PostgreSQL’s `COPY` command:

```sql
COPY Hospitals(
    Hospital_Name,
    Location,
    Department,
    Doctors_Count,
    Patients_Count,
    Admission_Date,
    Discharge_Date,
    Medical_Expenses
)
FROM 'Hospital_data2.csv'
DELIMITER ',' CSV HEADER;
```
📊 Key Analysis & SQL Queries
1️⃣ Total Number of Patients
Calculates the total number of patients across all hospitals.
2️⃣ Average Number of Doctors per Hospital
Finds the average doctor count for each hospital.
3️⃣ Top 3 Departments by Patient Count
Identifies departments with the highest number of patients.
4️⃣ Hospital with the Highest Medical Expenses
Determines which hospital incurred the maximum total medical expenses.
5️⃣ Daily Average Medical Expenses
Calculates average medical expenses per day for each hospital based on stay duration.
6️⃣ Longest Hospital Stay

Finds the patient record with the longest admission duration.
7️⃣ Total Patients Treated per City
Aggregates patient count by hospital location.
8️⃣ Average Length of Stay per Department
Analyzes how long patients stay on average in each department.
9️⃣ Department with the Lowest Number of Patients
Identifies departments with the least patient volume.
🔟 Monthly Medical Expenses Report
Generates a month-wise summary of total medical expenses.

📈 Insights Gained
* Patient distribution across departments and cities
* Hospital-level performance based on expenses
* Trends in medical costs over time
* Average length of stay by department

🚀 Future Improvements
* Add more tables (Doctors, Patients, Treatments)
* Create views and stored procedures
* Connect the database to a BI tool (Power BI / Tableau)
* Perform advanced analytics using window functions

[Raju Kampur]
Aspiring Data Analyst | SQL | PostgreSQL



