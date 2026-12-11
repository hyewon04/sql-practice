SELECT mgr,
       COUNT(*) emp_cnt,
       SUM(sal) sum_sal,
       ROUND(AVG(sal),1) avg_sal   
  FROM emp
 GROUP BY mgr
 ORDER BY emp_cnt DESC,mgr;