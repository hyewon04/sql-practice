-- WITH
-- STEP1. 전체사원 조회
-- STEP2. 급여가 2000이상 사원
-- STEP3. 부서별 그룹 인원수

WITH step1 AS(
    SELECT *
      FROM emp
),
step2 AS (
    SELECT *
      FROM step1
     WHERE sal >= 2000
),
step3 AS (
    SELECT deptno,
           COUNT(*) emp_count
      FROM step2
     GROUP BY deptno
)
SELECT *
  FROM step3;