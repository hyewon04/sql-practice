col rpad_name for a20
SELECT ename,
       job,
       RPAD(ename,10,'-') rpad_name
  FROM emp 
 WHERE deptno = 10;