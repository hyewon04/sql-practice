col lpad_name for a20
SELECT ename,
       job,
       LPAD(ename,9,'123456789') lpad_name
  FROM emp
 WHERE deptno = 20;