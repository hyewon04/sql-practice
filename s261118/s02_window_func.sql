SELECT empno,
       ename,
       deptno,
       sal,
       SUM(sal) OVER (PARTITION BY  deptno) dept_total_sal
  FROM emp 
 ORDER BY deptno, empno;