WITH colors AS(
    SELECT 'RED' AS color FROM dual
    UNION ALL
    SELECT 'BLUE' AS color FROM dual
),
sizes AS (
    SELECT 'S' AS size_name FROM dual
    UNION ALL
    SELECT 'M' AS size_name FROM dual
    UNION ALL
    SELECT 'L' AS size_name FROM dual
)
SELECT c.color,
       s.size_name
  FROM colors C 
 CROSS JOIN sizes S
 ORDER BY C.color, S.size_name;