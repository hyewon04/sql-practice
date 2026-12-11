select deptno,
       COUNT(*) emp_count
  FROM emp 
 GROUP BY deptno
 HAVING COUNT(*) >= 4
 ORDER BY deptno;