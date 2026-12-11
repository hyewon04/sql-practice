SELECT deptno,
       COUNT(*) emp_count
  FROM emp 
 GROUP BY deptno
 ORDER BY deptno;