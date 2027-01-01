-- День 1: SELECT, фильтрация, NULL, сортировка, LIMIT, DISTINCT


-- Задача 8. Диапазон и поиск по шаблону
-- 8.1. В таблице progress найти записи, где score находится в диапазоне от 50 до 80 включительно. Вывести progress_id, student_id, lesson_id, score (можно ограничить 20 строками).
-- 8.2. В таблице lessons найти все уроки, в теме (topic) которых встречается слово «Физика». Вывести lesson_id, topic, difficulty, duration_min.


-- Задача 1. Самые новые ученики
-- Вывести student_id, created_at, grade, country для 10 учеников с самой поздней датой регистрации.

SELECT student_id, created_at, grade,country 
FROM students
ORDER BY created_at DESC
LIMIT 10;


-- Задача 2. Ученики из RU за 30 дней
-- Найти student_id, created_at, country тех, кто из RU и зарегистрировался за последние 30 дней. Сортировка — от новых к старым.

SELECT student_id, created_at, country 
FROM students
WHERE country = 'RU'
	AND created_at >= (NOW() - INTERVAL '30 days')
ORDER BY created_at desc
LIMIT 10;


-- Задача 3. Сложные уроки
-- Вывести все уроки, у которых уровень сложности >= 3. Отсортировать по duration_min(длительность урока) по убыванию, а при равной длительности — по difficulty по возрастанию.

SELECT *
FROM lessons
WHERE difficulty >=3 
ORDER BY DURATION_MIN DESC, DIFFICULTY ASC 


-- Задача 4. Начатые, но не завершённые
-- Найти записи, где completed_at IS NULL(если стоит дата то завершил, в противном случае не завершил). Вывести progress_id, student_id, lesson_id, started_at. Ограничить вывод 20 строками.

SELECT progress_id, student_id, lesson_id, started_at
FROM PROGRESS
WHERE COMPLETED_AT IS NULL 
LIMIT 20 


-- Задача 5. Неполные данные
-- В progress найти строки, где урок завершён (completed_at IS NOT NULL), но при этом score IS NULL или mistakes IS NULL.

SELECT
student_id,
completed_at, 
score,
mistakes
FROM PROGRESS
WHERE COMPLETED_AT IS NOT NULL AND (SCORE IS NULL OR MISTAKES IS NULL) 



-- ЗАДАЧА 5
SELECT
    COUNT(*) AS total_rows_in_progress,

    -- Тип 1: урок завершён, но нет оценки или ошибок
    COUNT(*) FILTER (
        WHERE completed_at IS NOT NULL
          AND (score IS NULL OR mistakes IS NULL)
    ) AS bad_type_1_completed_without_score,

    -- Тип 2: урок НЕ завершён, но есть оценка или ошибки
    COUNT(*) FILTER (
        WHERE completed_at IS NULL
          AND (score IS NOT NULL OR mistakes IS NOT NULL)
    ) AS bad_type_2_incomplete_with_score,

    -- Общее количество плохих строк (оба типа вместе)
    COUNT(*) FILTER (
        WHERE (completed_at IS NOT NULL AND (score IS NULL OR mistakes IS NULL))
           OR (completed_at IS NULL   AND (score IS NOT NULL OR mistakes IS NOT NULL))
    ) AS total_bad_rows,

    -- Сколько уникальных учеников затронуто
    COUNT(DISTINCT student_id) FILTER (
        WHERE (completed_at IS NOT NULL AND (score IS NULL OR mistakes IS NULL))
           OR (completed_at IS NULL   AND (score IS NOT NULL OR mistakes IS NOT NULL))
    ) AS unique_bad_students
FROM progress;


-- Задача 6. События и активность
-- 6.1. Вывести все уникальные значения event_type из таблицы events.
-- 6.2. Посчитать количество уникальных учеников (student_id), у которых были события за последние 7 дней. 

-- 6.1.
SELECT DISTINCT EVENT_TYPE
FROM events;
-- 6.2.
SELECT  COUNT(DISTINCT(STUDENT_ID))
FROM EVENTS
WHERE EVENT_TIME >= NOW()-INTERVAL'7 DAYS'


-- Задача 7. Последние события за 7 дней
-- Вывести 20 последних событий за последние 7 дней: event_id, student_id, event_type, event_time. Сортировка по event_time по убыванию.

SELECT  *
FROM events 
WHERE event_time >= now()- interval'7 days'
ORDER BY event_time DESC 
LIMIT 20 

-- Задача 8. Диапазон и поиск по шаблону
-- 8.1. В таблице progress найти записи, где score находится в диапазоне от 50 до 80 включительно. Вывести progress_id, student_id, lesson_id, score (можно ограничить 20 строками).
-- 8.2. В таблице lessons найти все уроки, в теме (topic) которых встречается слово «Физика». Вывести lesson_id, topic, difficulty, duration_min.

-- 8.1.
SELECT count(*)
FROM progress 
--WHERE score >=50 and score <= 80
WHERE score BETWEEN 50 AND 80;

-- 8.2.
SELECT lesson_id, topic, difficulty, duration_min
FROM lessons
WHERE lower(topic) like '%физика%';
