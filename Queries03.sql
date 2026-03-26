USE HospitalDB;
GO
-- Query1
SELECT P.Name AS Patient_Name, P.DOB, W.Name AS Ward_Name
FROM Patient P
JOIN Ward W ON P.Ward_ID = W.Ward_ID;

-- Query2
SELECT P.Name AS Patient, D.CodeNumber AS Drug_Code, G.Dosage, N.Name AS Nurse
FROM Gives_Medication G
JOIN Patient P ON G.Patient_id = P.Patient_id
JOIN Drug D ON G.Drug_Code = D.CodeNumber
JOIN Nurse N ON G.Nurse_Number = N.Number;

--Query3
SELECT * FROM Drug 
WHERE Recommended_Dosage = '500mg';

--Query4
SELECT W.Name, COUNT(P.Patient_id) AS Total_Patients
FROM Ward W
LEFT JOIN Patient P ON W.Ward_ID = P.Ward_ID
GROUP BY W.Name;

--Query5
SELECT P.Name AS Patient, C.Name AS Consultant_Who_Examined
FROM Patient P
JOIN Examine E ON P.Patient_id = E.Patient_id
JOIN Consultant C ON E.Consultant_id = C.Consultant_id;

--Query6
SELECT Name FROM Nurse
WHERE Number IN (SELECT Supervisor_No FROM Ward);

--Query7
SELECT TOP 1 P.Name, COUNT(G.Log_ID) AS Times_Taken
FROM Patient P
JOIN Gives_Medication G ON P.Patient_id = G.Patient_id
GROUP BY P.Name
ORDER BY Times_Taken DESC;
