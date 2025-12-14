CREATE TABLE Hospitals(
	Hospital_Name VARCHAR(100),
	Location VARCHAR(50),
	Department VARCHAR(100),
	Doctors_Count INT,
	Patients_Count INT,
	Admission_Date DATE,
	Discharge_Date DATE,
	Medical_Expenses NUMERIC(10,2)
);
SELECT * FROM Hospitals;

COPY
 Hospitals(Hospital_Name, Location, Department, Doctors_Count, Patients_Count, Admission_Date, Discharge_Date, Medical_Expenses)
FROM '‪C:\Users\LENOVO\Music\Hospital_data2.csv'
DELIMITER',' CSV HEADER;

--Imported data directly into the sql

--1) Total number of patients
SELECT SUM(patients_count) AS Total_patients
FROM Hospitals;

--2) Average number of Doctors as per hospitals
SELECT hospital_name, AVG(doctors_count) AS Avg_doct_count
FROM Hospitals
GROUP BY hospital_name;

--3) Top 3 Departments with the highest number of patients:
SELECT department, SUM(Patients_Count) AS Total_Patients
FROM hospitals
GROUP BY department
ORDER BY Total_Patients DESC LIMIT 3;

--4) Hospital with the Maximum Medical Expenses
SELECT hospital_name, SUM(medical_expenses) AS Highest_expenses
FROM hospitals
GROUP BY hospital_name
ORDER BY Highest_expenses DESC LIMIT 1;

--5) Daily Average Medical Expenses:
SELECT Hospital_Name,
    AVG(Medical_Expenses / (Discharge_Date - Admission_Date + 1)) AS Avg_Expenses_Per_Day
FROM  Hospitals
GROUP BY Hospital_Name;

--6) Longest Hospital Stay:
SELECT Hospital_Name, Department, Patients_Count, Admission_Date, Discharge_Date,
    (Discharge_Date - Admission_Date) AS Stay_Duration
FROM Hospitals
ORDER BY Stay_Duration DESC LIMIT 1;

--7) Total Patients Treated Per City:
SELECT Location AS City, SUM(Patients_Count) AS Total_Patients
FROM Hospitals
GROUP BY Location;

--8) Average Length of Stay Per Department:
SELECT Department,
    AVG(Discharge_Date - Admission_Date) AS Avg_Stay_Days
FROM Hospitals
GROUP BY Department;

--9) Identify the Department with the Lowest Number of Patients:
SELECT Department, SUM(patients_count) AS Total_patients
FROM Hospitals
GROUP BY Department
ORDER BY Total_patients ASC LIMIT 1;

--10) Monthly Medical Expenses Report:
SELECT TO_CHAR(Admission_Date, 'YYYY-MM') AS Month,
    	SUM(Medical_Expenses) AS Total_Medical_Expenses
FROM Hospitals
GROUP BY TO_CHAR(Admission_Date, 'YYYY-MM')
ORDER BY Month;