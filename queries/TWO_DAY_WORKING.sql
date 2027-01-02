-- День 2

-- Задача 1. Сводка по таблицам
-- Одним запросом выведем количество строк в каждой из 5 таблиц. Две колонки: имя таблицы и количество строк.

SELECT 'students' , count(*)
FROM students
UNION ALL 
SELECT 'subscriptions',count(*)
FROM subscriptions
UNION ALL
SELECT 'progress',count(*)
FROM progress
UNION ALL
SELECT 'events', count(*)
FROM events
UNION ALL
SELECT 'lesson', count(*)
FROM lessons


-- Задача 2. Распределение учеников по странам. Выведем страну и число учеников,сортировка по убыванию.

SELECT 
count(student_id) as stud_count ,
country
FROM students
GROUP BY country
ORDER BY stud_count desc


-- Задача 3. Агрегаты по урокам. Для каждого lesson_id в таблице progress посчитаем:
-- общее число записей;
-- число завершённых записей;
-- средний score;
-- среднее число ошибок mistakes.
-- Выведи lesson_id и все 4 метрики. Отсортируем по lesson_id.


SELECT 
lesson_id,
count(*) as "Общее число записей",
count(completed_at) as not_null_completed_at,
round(avg(score),1) as avg_score,
round(avg(mistakes),1) as avg_mistakes
FROM 
progress
group by  lesson_id
order by lesson_id 


-- Задача 4. Completion rate по урокам
-- Для каждого урока посчитай долю завершённых попыток, округли до 1 знака после запятой. 
-- Выведи lesson_id, общее число попыток, число завершённых, процент завершения. 
-- Отсортируй по проценту от меньшего к большему.

SELECT  
lesson_id,
count(*) AS "Общее число попыток",
count(completed_at) AS "Завершенные попытки",
round((100.0*count(completed_at)/count(*)),1) AS "share_completed_%"
FROM progress
GROUP BY  lesson_id
ORDER  BY "share_completed_%"


-- Задача 5. Подписки по тарифам и статусам
-- Посчитай количество подписок для каждой комбинации plan и status. Отсортируй по plan, затем по количеству по убыванию.

SELECT 
plan, status,
count(student_id) AS count_stud
FROM subscriptions 
group by plan, status
order by plan asc , count_stud desc 



-- Задача 6. Только крупные страны (HAVING)
-- Посчитай количество учеников по странам, но оставь только страны, где учеников больше 200.

SELECT 
country,
count(student_id)
FROM students
GROUP BY country
HAVING count(student_id) > 200 




-- Задача 7. Условная агрегация в одной строке
-- Одним запросом по таблице subscriptions выведи одну строку с колонками: общее число подписок; количество trial; количество monthly; количество yearly; количество active.

SELECT  
COUNT(SUBSCRIPTION_ID) AS "ОБЩЕЕ ЧИСЛО ПОДПИСОК",
COUNT(PLAN) FILTER (WHERE PLAN='trial') AS "ПРОБНЫЕ",
COUNT(PLAN) FILTER (WHERE PLAN='monthly') AS "МЕСЯЧНЫЕ",
COUNT(PLAN) FILTER (WHERE PLAN='yearly') AS "ГОДОВЫЕ",
COUNT(STATUS) FILTER (WHERE STATUS='active') AS "АКТИВНЫЕ"
FROM subscriptions



-- Задача 8. Распределение баллов по корзинам
-- В progress (только где score IS NOT NULL) разбей баллы на 3 категории: < 50 — low; 50–79 — medium; >= 80 — high.

SELECT 
COUNT(SCORE),
CASE 
	WHEN SCORE < 50 THEN 'LOW' 
	WHEN SCORE >= 50 AND SCORE <=79 THEN 'MEDIUM'  
	WHEN SCORE >= 80 THEN 'HIGH' 
END AS CATEGORI
FROM progress
WHERE SCORE IS NOT NULL 
GROUP BY CATEGORI






