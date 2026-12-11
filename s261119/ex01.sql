SELECT deptno,
       COUNT(*) emp_cnt,
       SUM(sal) total_sal,
       ROUND(AVG(sal),2) avg_sal,
       MAX(sal) max_sal,
       MIN(sal) min_sal
  FROM emp
 GROUP BY deptno
 ORDER BY deptno;