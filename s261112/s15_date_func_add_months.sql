SELECT ename,
       hiredate,
       ADD_MONTHS(hiredate,6) AS after_6_moths
  FROM emp
 ORDER BY empno;