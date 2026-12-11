SELECT * FROM DEPT;
SELECT * FROM EMP;


------------
-- 문제 1 --
------------
SELECT *
  FROM DEPT T1
 WHERE NOT EXISTS( -- 서브쿼리의 조회 결과가 없는 경우 TRUE
    SELECT *
      FROM EMP T2
     WHERE T1.DEPTNO = T2.DEPTNO
 );


------------
-- 문제 2 --
------------

 -- 전체 사원의 정보와 부서명, 부서 평균 급여,
 -- 급여 차이를 조회하시오.
SELECT T1.EMPNO,
       T1.ENAME,
       (SELECT D.DNAME
          FROM DEPT D
         WHERE D.DEPTNO = T1.DEPTNO ) DNAME,
        T1.SAL,
        ROUND((SELECT AVG(SAL)
                FROM EMP E
                WHERE E.DEPTNO = T1.DEPTNO
        ),1) AVG_SAL,
        (T1.SAL-(SELECT AVG(SAL)
                FROM EMP E
                WHERE E.DEPTNO = T1.DEPTNO)
        ) SAL_DIFF
  FROM EMP T1
 ORDER BY T1.EMPNO
;

------------
-- 문제 3 --
------------
WITH DEPT_STATS AS(
    SELECT DEPTNO,
           COUNT(*) EMP_COUNT,
           SUM(NVL(SAL,0)) SUM_SAL,
           AVG(NVL(SAL,0)) AVG_SAL
      FROM EMP
     GROUP BY DEPTNO
     ORDER BY DEPTNO
),
TOTAL_STATS AS(
    SELECT AVG(NVL(SAL,0)) TOTAL_AVG
      FROM EMP
)
SELECT D.DNAME,
       S.EMP_COUNT,
       S.SUM_SAL,
       ROUND(S.AVG_SAL,2) AVG_SAL,
       ROUND(T.TOTAL_AVG,2) TOTAL_AVG,
       ROUND((S.AVG_SAL - T.TOTAL_AVG),2) SAL_DIFF,
       case
            WHEN S.AVG_SAL >= T.TOTAL_AVG THEN '평균 이상'
            ELSE '평균 미만'
       END STATUS
  FROM DEPT_STATS S
  JOIN DEPT D
    ON D.DEPTNO = S.DEPTNO
  CROSS JOIN TOTAL_STATS T
  ORDER BY AVG_SAL DESC
;