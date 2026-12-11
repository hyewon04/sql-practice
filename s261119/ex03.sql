col deptno for a15
SELECT CASE
            WHEN GROUPING(deptno) = 1 THEN '전체합계'
            ELSE TO_CHAR(deptno)
       END AS deptno,
       CASE
            WHEN GROUPING(job) = 1 THEN '소계'
            ELSE job
       END AS job,
       SUM(NVL(sal,0))as total_sal
  FROM emp
 GROUP BY ROLLUP(deptno,job)
 ORDER BY deptno, job;