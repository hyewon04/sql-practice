ALTER SESSION SET NLS_DATE_FORMAT = 'YYYY-MM-DD HH24:MI:SS';
SELECT SYSDATE AS today,
       SYSDATE - 7 AS before_7_day,
       SYSDATE + 7 AS after_7_day,
       SYSDATE + 1/24 AS after_1h_day
  FROM dual;