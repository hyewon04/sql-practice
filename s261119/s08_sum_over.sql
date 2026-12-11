SELECT ename,
       deptno,
       sal,
       SUM(sal) OVER(
        PARTITION BY deptno
        ORDER BY sal) as dept_total
  FROM emp;