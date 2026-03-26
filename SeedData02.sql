USE HospitalDB;
GO

-- 1. إضافة الممرضات (Nurses)
INSERT INTO Nurse (Number, Name, Address) VALUES 
(501, N'سارة أحمد', N'القاهرة، مدينة نصر'),
(502, N'منى محمد', N'الجيزة، الدقي'),
(503, N'ليلى محمود', N'الإسكندرية، جليم');

-- 2. إضافة الأقسام (Wards) وربطها بالممرضات المشرفات
INSERT INTO Ward (Ward_ID, Name, Supervisor_No) VALUES 
(1, N'القلب والقسطرة', 501),
(2, N'العناية المركزة', 502),
(3, N'الأطفال', 503);

-- 3. إضافة الاستشاريين (Consultants)
INSERT INTO Consultant (Consultant_id, Name) VALUES 
(101, N'د. أحمد شاكر'),
(102, N'د. مصطفى محمود'),
(103, N'د. هاني الناظر');

-- 4. إضافة المرضى (Patients) وربطهم بالأقسام والاستشاريين
INSERT INTO Patient (Patient_id, Name, DOB, Ward_ID, Assigned_Consultant_ID) VALUES 
(202401, N'محمد حسن', '1990-01-15', 1, 101),
(202402, N'إبراهيم علي', '1985-06-20', 2, 102),
(202403, N'ياسين عمر', '2015-03-10', 3, 103);

-- 5. إضافة الأدوية (Drugs)
INSERT INTO Drug (CodeNumber, Recommended_Dosage) VALUES 
(901, '500mg'),
(902, '10mg'),
(903, '100mg');

-- 6. إضافة أسماء البراندات للأدوية (Multi-valued Attribute)
INSERT INTO Drug_Brands (Drug_Code, BrandName) VALUES 
(901, 'Panadol'),
(901, 'Adol'),
(902, 'Concor'),
(903, 'Aspirin');

-- 7. إضافة عمليات فحص (Examine - Many to Many)
-- المريض 202401 فحصوا الاستشاري 101 (الأساسي) وكمان 102
INSERT INTO Examine (Patient_id, Consultant_id) VALUES 
(202401, 101),
(202401, 102),
(202402, 102);

-- 8. تسجيل عمليات إعطاء الدواء (Gives_Medication - Ternary)
INSERT INTO Gives_Medication (Patient_id, Nurse_Number, Drug_Code, Dosage, Date, Time) VALUES 
(202401, 501, 901, '500mg', '2026-03-26', '08:00:00'),
(202402, 502, 902, '5mg', '2026-03-26', '09:30:00');