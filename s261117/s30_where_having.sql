SELECT deptno,
       COUNT(*) emp_count,
       ROUND(AVG(NVL(sal,0)),2) emp_avg
  FROM emp 
 WHERE sal >= 1000
 GROUP BY deptno
 HAVING AVG(NVL(sal,0)) >= 2000
 ORDER BY deptno;