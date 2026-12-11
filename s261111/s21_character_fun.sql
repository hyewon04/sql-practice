col "CONCAT(ename,job)" for a20
col "ENAME||','||JOB" for a15
SELECT ename,
       job,
       CONCAT(ename,job),
       ename|| ',' || job 
  from emp 
 WHERE deptno = 10;