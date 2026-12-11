col date3 for a20
col date4 for a24
SELECT TO_CHAR(DATE '2026-11-16','YYYY-MM-DD') AS date1,
       TO_CHAR(DATE '2026-11-16','YYYY.MM.DD') AS date2,
       TO_CHAR(SYSDATE,'YYYY/MM/DD HH24:MI:SS') AS date3,
       TO_CHAR(SYSDATE,'YYYY/MM/DD HH24:MI:SS AM') AS date4
  FROM dual;