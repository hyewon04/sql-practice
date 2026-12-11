SELECT deptno,
       ROUND(AVG(NVL(sal,0)),2) as avg_sal
  FROM emp 
 GROUP BY deptno
 HAVING AVG(NVL(sal,0)) >= 2000
 ORDER BY deptno;