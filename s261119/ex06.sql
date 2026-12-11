SELECT SUM(DECODE(deptno,10,sal)) D10_SUM,
       ROUND(AVG(DECODE(deptno,10,sal)),2) D10_AVG,
       MAX(DECODE(deptno,10,sal)) D10_MAX,
       SUM(DECODE(deptno,20,sal)) D20_SUM,
       ROUND(AVG(DECODE(deptno,20,sal)),2) D20_AVG,
       MAX(DECODE(deptno,20,sal)) D20_MAX,
       SUM(DECODE(deptno,30,sal)) D30_SUM,
       ROUND(AVG(DECODE(deptno,30,sal)),2) D30_AVG,
       MAX(DECODE(deptno,30,sal)) D30_MAX
  FROM emp;

COL DEPTNO FOR 9999
SELECT *
  FROM (
    SELECT deptno,
           sal
      FROM emp 
  )
 PIVOT(
   SUM(sal) as SUM,
   AVG(sal) as AVG,
   MAX(sal) as MAX
   FOR deptno IN (
      10 AS D10,
      20 AS D20,
      30 AS D30
   )
) 
;  