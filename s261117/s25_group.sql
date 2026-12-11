SELECT COUNT(*) as emp_count,
       SUM(sal) as total_sal,
       ROUND(AVG(sal),2)as avg_sal,
       MAX(sal) max_Sal,
       MIN(Sal) min_Sal
  from emp;