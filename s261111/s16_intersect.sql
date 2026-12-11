SELECT deptno
  FROM emp 
 WHERE job= 'MANAGER'
INTERSECT
 SELECT deptno
  FROM emp 
 WHERE job= 'CLERK';