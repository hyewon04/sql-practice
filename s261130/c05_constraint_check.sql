-- check 조건 sal >= 0
ALTER TABLE emp_cons
ADD CONSTRAINT CK_EMP_CONS_SAL
CHECK(SAL >= 0);

-- SAL 테스트 
INSERT INTO EMP_CONS (EMPNO,
    ENAME,
    SAL,
    DEPTNO
   ) VALUES ( 8000, 'LEE', -1, 20);

---------------------------------------------------
-- age 컬럼 생성
ALTER TABLE emp_cons
ADD AGE NUMBER(3);

-- 나이 제한 범위 0 ≤ age ≤ 150
ALTER TABLE emp_cons
ADD CONSTRAINT CH_EMP_CONS_AGE
CHECK(AGE BETWEEN 0 AND 150);

rollback;

SELECT * FROM emp_cons;

-- 제한 범위 초과
UPDATE EMP_CONS 
   SET AGE = 151
 WHERE empno = 7369;