EXPLAIN PLAN FOR
SELECT deptno,
       SUM(sal) total_sal      
  FROM emp 
 GROUP BY ROLLUP(deptno)
 ORDER BY deptno NULLS LAST;