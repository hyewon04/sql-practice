-- PIVOT을 이용한 부서별 직급 사원수 분석 
SELECT * 
  FROM (
    SELECT deptno,
           job,
           sal
      FROM emp   
    )
 PIVOT(
    COUNT(sal)
    FOR job
    IN(  
         'CLERK' as CLERK
        ,'MANAGER' as MANAGER
        ,'ANALYST' as ANALYST
        ,'SALESMAN' as SALESMAN
        ,'PRESIDENT' as PRESIDENT
    )
  )
 ORDER BY deptno
;