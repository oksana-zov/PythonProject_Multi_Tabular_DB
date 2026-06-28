-- Кто сделал пожертвование и на какую сумму? (Donations + Sponsors)
SELECT
    S.Name AS SponsorName,
    DN.Amount,
    DN.Date
FROM Donations AS DN
JOIN Sponsors AS S ON DN.SponsorId = S.Id;

-- В каких отделениях находятся палаты? (Wards + Departments)
SELECT W.Name AS WardName, D.Name AS DepartmentName
FROM Wards AS W
JOIN Departments AS D ON W.DepartmentId = D.Id;

-- Кто сделал пожертвование и куда? (Donations + Sponsors + Departments)
SELECT S.Name AS Sponsor, D.Name AS Department, DN.Amount
FROM Donations AS DN
JOIN Sponsors AS S ON DN.SponsorId = S.Id
JOIN Departments AS D ON DN.DepartmentId = D.Id;

-- Какой врач и какое обследование проводит? (DoctorsExaminations + Doctors + Examinations)
SELECT Dr.Surname, E.Name AS Examination
FROM DoctorsExaminations AS DE
JOIN Doctors AS Dr ON DE.DoctorId = Dr.Id
JOIN Examinations AS E ON DE.ExaminationId = E.Id;

-- 5. Полное расписание с указанием палаты (4 таблицы)
SELECT Dr.Surname, E.Name, W.Name AS Ward, DE.StartTime
FROM DoctorsExaminations AS DE
JOIN Doctors AS Dr ON DE.DoctorId = Dr.Id
JOIN Examinations AS E ON DE.ExaminationId = E.Id
JOIN Wards AS W ON DE.WardId = W.Id;