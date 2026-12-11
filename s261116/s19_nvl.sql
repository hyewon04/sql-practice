SELECT empno,
       ename,
       sal,
       comm,
       NVL(comm,0) comm_null
  FROM emp 
 ORDER BY empno;