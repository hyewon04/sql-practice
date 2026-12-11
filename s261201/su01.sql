-- 전체 사원의 평균 급여보다 많은 사원을 조회한다. 
SELECT empno,
       ename,
       sal
  FROM emp 
 WHERE sal > (
    SELECT AVG(sal)
      FROM emp
  );

-- scott과 동일한 부서에 근무하는 사원
SELECT empno,
       ename,
       deptno
  FROM emp
WHERE deptno = (
        SELECT deptno
        FROM emp
        WHERE ename = 'SCOTT'
);