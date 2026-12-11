col rpad_name for a12
SELECT ename,
       job,
       RPAD(ename,9,SUBSTR('123456789',LENGTH(ename) + 1)) rpad_name
  FROM emp
 WHERE deptno = 20;