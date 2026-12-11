SELECT deptno
  FROM emp 
 WHERE job= 'MANAGER'
UNION ALL 
 SELECT deptno
  FROM emp 
 WHERE job= 'CLERK';