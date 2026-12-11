SELECT empno,
       ename,
       TO_CHAR(sal,'$999,999') AS sal
  FROM emp
 ORDER BY empno;  
