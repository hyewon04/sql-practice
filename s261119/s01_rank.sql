-- 급여 순위
SELECT empno,
       ename,
       sal,
       RANK() OVER(
        ORDER BY sal DESC
       ) AS sal_rank
  FROM emp;