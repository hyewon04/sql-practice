SELECT TO_CHAR(
               CAST(TIMESTAMP'2026-11-16 12:07:10.123456' as DATE),
               'YYYY-MM-DD HH24:MI:SS'
               )as result
  FROM dual;