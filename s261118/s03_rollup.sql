EXPLAIN PLAN FOR
SELECT deptno,
       SUM(sal) total_sal      
  FROM emp 
 GROUP BY deptno
UNION ALL
SELECT NULL deptno,
       SUM(sal) total_sal      
  FROM emp
 ORDER BY deptno NULLS LAST;