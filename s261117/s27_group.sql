SELECT deptno,
       job,
       AVG(NVL(sal,0)) avg_sal
  FROM emp
 GROUP BY deptno,job
 ORDER BY deptno,job;