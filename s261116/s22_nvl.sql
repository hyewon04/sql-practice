SELECT empno,
       ename,
       NVL2(comm,'커미션 있음','커미션 없음') comm_status
  FROM emp 
 ORDER BY empno;