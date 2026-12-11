SELECT deptno
  FROM emp 
 WHERE job= 'MANAGER'
UNION
 SELECT deptno
  FROM emp 
 WHERE job= 'CLERK';