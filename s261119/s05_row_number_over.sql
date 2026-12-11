-- 부서별 급여 상위2명
SELECT A.*
  FROM(
    SELECT empno,
           ename,
           deptno,
           sal,
           ROW_NUMBER() OVER (
             PARTITION BY deptno
             ORDER BY sal DESC
           ) rn
      FROM emp
)A
WHERE rn <= 2;