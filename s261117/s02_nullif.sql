col ename for a12
SELECT empno,
       ename,
       comm,
       NULLIF(comm,0) as comm_result
  FROM emp 
 WHERE comm is not null 
ORDER BY empno;