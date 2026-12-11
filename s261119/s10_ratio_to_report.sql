SELECT empno,
       ename,
       sal,
       deptno,
       SUM(SAL) OVER(PARTITION by deptno) total_sal,
       ROUND(
        RATIO_TO_REPORT(sal) 
        OVER(
            PARTITION BY deptno
        )*100,2) sal_percent
  FROM emp
;
  