SELECT ename,
       deptno,
       sal,
       SUM(sal) OVER(
        ORDER BY empno
        ROWS BETWEEN 1 PRECEDING
             AND 1 FOLLOWING
       ) as running_total
  FROM emp;