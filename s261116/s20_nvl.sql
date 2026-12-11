SELECT empno,
       ename,
       (sal*12)+NVL(comm,0) annual_sal,
       comm,
       NVL(comm,0) comm_null
  FROM emp 
 ORDER BY empno;