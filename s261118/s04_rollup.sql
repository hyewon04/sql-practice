SELECT deptno,
       job,
       SUM(sal) total_sal      
  FROM emp 
 GROUP BY ROLLUP(deptno,job)
 ORDER BY deptno NULLS LAST, job;