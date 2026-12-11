-- 부서별, job 급여 순위 
col ename for a12
SELECT empno,
       deptno,
       ename,
       sal,
       deptno,
       job,
       RANK() OVER(
        PARTITION BY deptno, job
        ORDER BY sal DESC
       ) AS sal_rank
  FROM emp;