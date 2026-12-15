SET search_path = oiaz, public;

SELECT * FROM unit;


SET search_path = oiaz, public;

SELECT * 
FROM unit;

SELECT 
    report_id   AS "Номер донесення",
    report_date AS "Дата",
    direction   AS "Напрямок",
    report_type AS "Тип",
    severity    AS "Критичність"
FROM report
LIMIT 15;

-- Термінові розвідувальні донесення (SPOTREP) високої критичності (4 або 5)
-- на Східному ('E') та Південному ('S') напрямках
SELECT 
    report_id,
    report_dt,
    unit_id,
    direction,
    severity,
    summary
FROM report
WHERE report_type = 'SPOTREP'
  AND severity >= 4
  AND direction IN ('E', 'S')
LIMIT 20;

-- 1. Донесення за останні 7 діб із критичністю від 3 до 5
SELECT 
    report_id,
    report_dt,
    direction,
    report_type,
    severity
FROM report
WHERE report_dt >= now() - INTERVAL '7 days'
  AND severity BETWEEN 3 AND 5
ORDER BY report_dt DESC
LIMIT 25;

-- 2. Пошук донесень, у тексті яких згадується номер '#105'
SELECT report_id, report_date, summary
FROM report
WHERE summary ILIKE '%#105%'
LIMIT 10;

-- Перелік усіх унікальних типів показників у базі
SELECT DISTINCT metric
FROM report_item;

-- Топ-10 найсвіжіших бойових донесень (SITREP) з найвищою критичністю
SELECT 
    report_dt,
    unit_id,
    direction,
    severity,
    summary
FROM report
WHERE report_type = 'SITREP'
ORDER BY severity DESC, report_dt DESC
LIMIT 100;

--1.	Виведіть перші 15 логістичних донесень (LOGREP) на Північному напрямку ('N'), відсортованих від найновіших до найстаріших.

SELECT report_id, report_dt, unit_id, direction, report_type, severity, summary
FROM report
WHERE report_type = 'LOGREP'
  AND direction = 'N'
ORDER BY report_dt DESC
LIMIT 15;

--2.	Знайдіть усі записи у таблиці report_item за показником drone_mentions, де зафіксовано 8 або більше БпЛА (value >= 8). Виведіть перші 20 результатів за спаданням кількості.

SELECT item_id, report_id, metric, value
FROM report_item
WHERE metric = 'drone_mentions'
  AND value >= 8
ORDER BY value DESC, item_id ASC
LIMIT 20;

--3.	Отримайте список усіх донесень за вчорашню добу (report_date = CURRENT_DATE - 1) із критичністю 5.
SELECT report_id, report_date, report_dt, unit_id, direction, report_type, summary
FROM report
WHERE report_date = CURRENT_DATE - 1
  AND severity = 5
ORDER BY report_dt DESC;

-- Донесення із зазначенням коду та назви підрозділу замість числового ID
SELECT 
    r.report_id,
    r.report_dt,
    u.unit_code,
    u.unit_name,
    r.direction,
    r.report_type,
    r.severity
FROM report r
INNER JOIN unit u ON r.unit_id = u.unit_id
WHERE r.severity = 5
		ORDER BY r.report_dt DESC
		LIMIT 15;

