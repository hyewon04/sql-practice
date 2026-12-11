-- 직책이 MANAGER인 사원이 근무하는 부서의 모든 사원을 조회하세요.
SELECT empno,
       ename,
       job,
       deptno
  FROM emp
 WHERE deptno IN(
    SELECT deptno
      FROM emp 
     WHERE job = 'MANAGER'
 )
 ORDER BY deptno;

-- EXISTS
-- 존재하는 부서 숫자를 입력한다면 모두 나옴
SELECT *
  FROM dept 
 WHERE exists (
    SELECT 'X'
      FROM dept 
     WHERE deptno = &deptno
 );
