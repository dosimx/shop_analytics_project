-- 1. Вывести все товары
SELECT * FROM Products;
-- 2. Вывести все категории
SELECT name FROM Categories;
-- 3. Найти самый дорогой товар
SELECT * FROM Products
ORDER BY price DESC
LIMIT 1;
-- 4. Самый дешевый товар
SELECT * FROM Products
ORDER BY price ASC
LIMIT 1;
-- 5. Вывести товары дороже 50000
SELECT * FROM Products
WHERE price > 50000;
-- 6. Первые 10 продаж
SELECT * FROM Sales
ORDER BY sale_date ASC
LIMIT 10;
-- 7. Продажи с количеством купленного товара больше 3
SELECT * FROM Sales
WHERE quantity > 3;
-- 8. Все продажи с суммой более 100000
SELECT * FROM Sales
WHERE total_amount > 100000;
-- 9. Товары с названием "Книга"
SELECT * FROM Products
WHERE name LIKE '%Книга%';
-- 10. Продажи за дату 2023-05-15
SELECT * FROM Sales
WHERE DATE(sale_date) = '2023-05-15';
-- 11. Общее количество категорий
SELECT COUNT(*) AS "Количество категорий" FROM Categories;
-- 12. Общее количество товаров в базе
SELECT COUNT(*) AS "Количество товаров" FROM Products;
-- 13. Найти среднюю цену всех товаров
SELECT AVG(price) as "Средняя цена товаров" FROM Products;
-- 14. Общая сумма выручки за все время
SELECT SUM(total_amount) AS "Общая сумма выручки" FROM Sales;
-- 15. Максимальная сумма одного чека
SELECT MAX(total_amount) AS "Максимальная сумма" FROM Sales;
-- 16. Минимальная сумма одного чека
SELECT MIN(total_amount) AS "Минимальная сумма" FROM Sales;
-- 17. Общее количество проданных товаров за все время
SELECT SUM(quantity) AS "Общее количество проданных товаров" FROM Sales;
-- 18. ID товара и количество его продаж
SELECT product_id, SUM(quantity) AS "Общее количество продаж" FROM Sales
GROUP BY product_id;
-- 19. ID товара и общая сумма выручки
SELECT product_id, SUM(total_amount) AS "Сумма выручки" FROM Sales
GROUP BY product_id;
-- 20. ID товаров, общая выручка которых превысила 1 000 000
SELECT product_id, SUM(total_amount) AS "Сумма выручки" FROM Sales
GROUP BY product_id
HAVING SUM(total_amount) > 1000000;
-- 21. Количество продаж по дням
SELECT DATE(sale_date), COUNT(*) AS "Продажи в этот день" FROM Sales
GROUP BY DATE(sale_date);
-- 22. День с максимальной вырукой
SELECT DATE(sale_date), SUM(total_amount) AS "Продажи в этот день" FROM Sales
GROUP BY DATE(sale_date)
ORDER BY SUM(total_amount) DESC
LIMIT 1;
-- 23. Название товара и название его категории
SELECT p.name AS "Товар", c.name AS "Категория"
FROM Products AS p
JOIN Categories AS c
ON p.category_id = c.category_id;
-- 24. Список продаж с указанием названия товара
SELECT s.*, p.name AS "product_name"
FROM Sales AS s
JOIN Products AS p
ON s.product_id = p.product_id;
-- 25. Вывести названия категорий и общую сумму выручки по каждой из них
SELECT c.name AS "Категория", SUM(s.total_amount) AS "Сумма выручки" 
FROM Categories AS c
JOIN Products AS p
ON c.category_id = p.category_id
JOIN Sales AS s
ON p.product_id = s.product_id
GROUP BY c.name;
-- 26. Вывести название категории в которой самый дорогой средний чек
SELECT c.name AS "Категория", AVG(s.total_amount) AS "Средний чек"
FROM Categories AS c
JOIN Products AS p
ON c.category_id = p.category_id
JOIN Sales AS s
ON p.product_id = s.product_id
GROUP BY c.name
ORDER BY AVG(s.total_amount) DESC
LIMIT 1;
-- 27. Вывести информацию о продажах (Дата, Название товара, Категория, Сумма).
SELECT s.sale_date AS "Дата", p.name AS "Продукт", c.name AS "Категория", s.total_amount AS "Сумма"
FROM Sales AS s
JOIN Products AS p
ON s.product_id = p.product_id
JOIN Categories AS c
ON p.category_id = c.category_id;
-- 28. Найти названия товаров, которые ни разу не продавались (если такие есть, использовать LEFT JOIN).
SELECT p.name AS "Продукт"
FROM Products AS p
LEFT JOIN Sales AS s
ON p.product_id = s.product_id
WHERE s.sale_id is NULL;
-- 29. Вывести товары, цена которых выше средней цены всех товаров.
SELECT p.*
FROM Products AS p
WHERE p.price > (
	SELECT AVG(price) FROM Products
);
-- 30. Найти топ-3 самых продаваемых товара (по выручке) с указанием их названия и названия категории.
SELECT p.name AS "Товар", c.name AS "Категория", SUM(s.total_amount) AS "Выручка"
FROM Products AS p
JOIN Categories AS c
ON p.category_id = c.category_id
JOIN Sales AS s
ON s.product_id = p.product_id
GROUP BY p.name, c.name
ORDER BY SUM(s.total_amount) DESC
LIMIT 3;