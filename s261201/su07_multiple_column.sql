-- 부서별 최고 급여를 받는 사원 조회
SELECT empno,
       ename,
       deptno,
       sal
  FROM emp 
 WHERE (deptno, sal) IN (
    SELECT deptno,
           MAX(sal)
      FROM emp 
     GROUP BY deptno
 )
 ORDER BY deptno, sal;

