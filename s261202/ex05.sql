-- 전체 평균 급여 이상의 급여를 받는 사원을 대상으로 
-- 부서명, 관리자명, 급여 등급을 조회하고 페이징을 구현하시오.

-- 테이블 확인
SELECT * FROM emp;
SELECT * FROM dept;
SELECT * FROM salgrade;

-- 전체 평균 급여 이상의 급여
SELECT AVG(NVL(sal,0))
  FROM emp;

--------------------------
SELECT B.RNUM,
       B.TOTAL_COUNT,
       CEIL(B.TOTAL_COUNT/3) TOTAL_PAGES, -- 페이지 넘버 만드는 코드 
       B.EMPNO,
       B.ENAME,
       B.DNAME,
       B.SAL,
       B.GRADE,
       B.MGR_NAME
   FROM(
        SELECT ROWNUM AS RNUM, A.*
        FROM (
                SELECT COUNT(*) OVER() AS total_count,
                    e.empno,
                    e.ename,
                    d.dname,
                    e.sal,
                    s.grade,
                    NVL(m.ename, '관리자 없음') mgr_name
                FROM emp e 
                JOIN dept d 
                    ON e.deptno = d.deptno
                JOIN salgrade s 
                    ON e.sal BETWEEN s.losal AND s.hisal
                LEFT OUTER JOIN emp m 
                    ON e.mgr = m.empno
                WHERE e.sal >= (SELECT AVG(NVL(sal,0))
                                FROM emp)
                ORDER BY e.sal DESC, e.empno ASC
        ) A
        WHERE ROWNUM <= 6  -- ROWNUM 6까지
) B 
WHERE B.RNUM >= 4  -- RUWNUM 4부터
;

-- WITH 문
WITH EMP_INFO as(
                SELECT COUNT(*) OVER() AS total_count,
                    e.empno,
                    e.ename,
                    d.dname,
                    e.sal,
                    s.grade,
                    NVL(m.ename, '관리자 없음') mgr_name
                FROM emp e 
                JOIN dept d 
                    ON e.deptno = d.deptno
                JOIN salgrade s 
                    ON e.sal BETWEEN s.losal AND s.hisal
                LEFT OUTER JOIN emp m 
                    ON e.mgr = m.empno
                WHERE e.sal >= (SELECT AVG(NVL(sal,0))
                                FROM emp)
                ORDER BY e.sal DESC, e.empno ASC
),
EMP_PAGING AS (
    SELECT ROWNUM AS RNUM, A.*
      FROM EMP_INFO A
     WHERE ROWNUM <= 6 -- ROWNUM 6까지
     -- WHERE ROWNUM <= :PAGE_NO * :PAGE_SIZE
)
SELECT B.RNUM,
       B.TOTAL_COUNT,
       CEIL(B.TOTAL_COUNT/3) TOTAL_PAGES, -- 페이지 넘버 만드는 코드 
       B.EMPNO,
       B.ENAME,
       B.DNAME,
       B.SAL,
       B.GRADE,
       B.MGR_NAME
  FROM EMP_PAGING B 
 WHERE B.RNUM >= 4;  --RUWNUM 4부터
-- WHERE B.NUM>= (:PAGE_NO -1) * :PAGE_SIZE +1; 직접 입력 받는 법