-- PIVOT을 이용한 부서별 직급 급여 합계 
SELECT * 
  FROM (
    SELECT deptno,
           job,
           sal
      FROM emp   
    )
 PIVOT(
    SUM(sal)
    FOR job
    IN(  
         'CLERK' as CLERK
        ,'MANAGER' as MANAGER
        ,'ANALYST' as ANALYST
        ,'SALESMAN' as SALESMAN
        ,'PRESIDENT' as PRESIDENT
    )
  )
;