SELECT empno,
       ename,
       hiredate,
       TRUNC(MONTHS_BETWEEN(SYSDATE,hiredate)) AS work_months
  FROM emp
 ORDER BY empno;