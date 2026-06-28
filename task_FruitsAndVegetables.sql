-- Полный список продуктов с расшифровкой типа и цвета (3 таблицы)
SELECT P.Name AS ProductName, T.TypeName, C.ColorName, P.Calories
FROM dbo.Products AS P
JOIN dbo.ProductTypes AS T ON P.TypeId = T.Id
JOIN dbo.Colors AS C ON P.ColorId = C.Id;

-- Список только фруктов (фильтрация по связанной таблице)
SELECT P.Name, P.Calories
FROM dbo.Products AS P
JOIN dbo.ProductTypes AS T ON P.TypeId = T.Id
WHERE T.TypeName = 'Фрукт';

-- Количество продуктов каждого цвета (GROUP BY)
SELECT C.ColorName, COUNT(P.Id) AS ProductCount
FROM dbo.Colors AS C
JOIN dbo.Products AS P ON C.Id = P.ColorId
GROUP BY C.ColorName;

-- Средняя калорийность овощей и фруктов (GROUP BY + AVG)
SELECT T.TypeName, AVG(P.Calories) AS AvgCalories
FROM dbo.ProductTypes AS T
JOIN dbo.Products AS P ON T.Id = P.TypeId
GROUP BY T.TypeName;

--Продукты, которые красные И являются фруктами (Двойное условие)
SELECT P.Name, T.TypeName, C.ColorName
FROM dbo.Products AS P
JOIN dbo.ProductTypes AS T ON P.TypeId = T.Id
JOIN dbo.Colors AS C ON P.ColorId = C.Id
WHERE T.TypeName = 'Фрукт' AND C.ColorName = 'Красный';