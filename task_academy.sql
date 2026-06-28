-- Список студентов с названием их группы и факультета
-- Для таблиц Students и Groups
SELECT S.LastName, S.FirstName, G.GroupName, G.FacultyID
FROM dbo.Students AS S
JOIN dbo.Groups AS G ON S.GroupId = G.Id;

-- Какие предметы ведет каждый преподаватель
-- Для таблиц Teachers, TeachersSubjects и Subjects
SELECT T.LastName AS TeacherSurname, T.FirstName AS TeacherName, Sub.SubjectName
FROM dbo.Teachers AS T
JOIN dbo.TeachersSubjects AS TS ON T.Id = TS.TeacherId
JOIN dbo.Subjects AS Sub ON TS.SubjectId = Sub.Id;

-- Оценки студентов по предметам
-- Для таблиц Achievements, Students и Subjects
SELECT S.LastName AS StudentSurname, Sub.SubjectName, A.Assesment AS Grade
FROM dbo.Achievements AS A
JOIN dbo.Students AS S ON A.StudentId = S.Id
JOIN dbo.Subjects AS Sub ON A.SubjectId = Sub.Id;

-- Количество студентов в каждой группе
SELECT G.GroupName, COUNT(S.Id) AS StudentCount
FROM dbo.Groups AS G
JOIN dbo.Students AS S ON G.Id = S.GroupId
GROUP BY G.GroupName;

-- Преподаватели, ведущие более 1 предмета
SELECT T.LastName, COUNT(TS.SubjectId) AS SubjectCount
FROM dbo.Teachers AS T
JOIN dbo.TeachersSubjects AS TS ON T.Id = TS.TeacherId
GROUP BY T.LastName
HAVING COUNT(TS.SubjectId) > 1;