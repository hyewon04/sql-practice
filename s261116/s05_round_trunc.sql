SELECT SYSDATE,
       ROUND(SYSDATE) AS round_date,
       TRUNC(SYSDATE) AS trunc_date
  FROM dual;