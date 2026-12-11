-- 직무가 MANAGER인 사원
SELECT ename,
       job,
       sal
    FROM emp
  WHERE job = 'MANAGER';