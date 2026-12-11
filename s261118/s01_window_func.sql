SELECT deptno,
       SUM(NVL(sal,0)) total_sal
  FROM emp 
 GROUP BY deptno
 ORDER BY deptno;