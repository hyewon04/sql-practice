SELECT TO_CHAR(
                TO_TIMESTAMP('2026-11-16 11:45:10.123456','YYYY-MM-DD HH24:MI:SS.FF6'),
                'YYYY-MM-DD HH24:MI:SS.FF6'
               ) AS date_result
  FROM dual;