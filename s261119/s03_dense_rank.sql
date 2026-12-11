-- 부서별 급여의  순위
SELECT empno,
       ename,
       sal,
       deptno,
       DENSE_RANK() OVER(
        PARTITION BY deptno
        ORDER BY sal DESC
       ) AS sal_rank
  FROM emp;