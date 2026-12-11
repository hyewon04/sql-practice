SELECT CASE 20
            WHEN 10 THEN 'ACCOUNTING'
            WHEN 20 THEN 'RESEARCH'
            WHEN 30 THEN 'SALES'
            ELSE 'UNKNOWN'
       END as result
  FROM dual;