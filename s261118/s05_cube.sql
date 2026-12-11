SELECT deptno,
       job,
       SUM(sal) total_sal      
  FROM emp 
 GROUP BY CUBE(deptno,job)
 ORDER BY deptno NULLS LAST,
          job NULLS LAST;