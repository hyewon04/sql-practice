SELECT empno,
       ename,
       hiredate
  FROM emp
 WHERE TO_CHAR(hiredate,'MM') IN ('11','12')
 ORDER BY hiredate;