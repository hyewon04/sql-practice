col ename for a12
SELECT empno,
       ename,
       TO_CHAR(hiredate,'YYYY-MM-DD') AS hiredate,
       TO_CHAR(ADD_MONTHS(hiredate,12),'YYYY-MM-DD' )AS first_anniversary
  FROM emp
 ORDER BY empno;