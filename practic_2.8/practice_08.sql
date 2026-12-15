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
