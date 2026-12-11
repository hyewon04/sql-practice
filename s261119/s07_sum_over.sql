SELECT ename,
       deptno,
       sal,
       SUM(sal) OVER() as total_sal
  FROM emp;