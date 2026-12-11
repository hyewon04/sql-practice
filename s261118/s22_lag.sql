select empno,
       ename,
       sal,
       LAG(sal,1,0) OVER(
        ORDER BY empno
       ) prev_sal
  FROM emp;
       