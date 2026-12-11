select empno,
       ename,
       sal,
       LEAD(sal,1) OVER(
        ORDER BY empno
       ) prev_sal
  FROM emp;