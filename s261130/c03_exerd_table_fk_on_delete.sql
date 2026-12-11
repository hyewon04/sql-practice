-- pk: 중복 데이터 입력
SELECT * FROM emp_cons;

INSERT INTO EMP_CONS (EMPNO,
    ENAME,
    SAL
   ) VALUES ( 7369, 'kim', 2500);

-- fk:
ALTER TABLE emp_cons
ADD CONSTRAINT FK_EMP_CONS_DEPT
FOREIGN KEY(deptno) 
REFERENCES dept_cons(deptno);

SELECT * FROM dept_cons;

-- 정상 데이터 -> 20번 부서 존재
INSERT INTO EMP_CONS (EMPNO,
    ENAME,
    SAL,
    DEPTNO
   ) VALUES ( 8000, 'kim', 2400, 20);

-- 실행 결과: 1 row inserted.
rollback;

-- 오류 데이터 -> 존재하지 않는 부서번호 입력
INSERT INTO EMP_CONS (EMPNO,
    ENAME,
    SAL,
    DEPTNO
   ) VALUES ( 8001, 'kim', 2400, 99);
-- 실행결과: ORA-02291: integrity constraint (SCOTT.FK_EMP_CONS_DEPT) violated - parent key not found

-- 부모 테이블 데이터 삭제 -> 20번 부서 삭제
DELETE FROM DEPT_CONS
WHERE deptno = 20;

-- FOREIGN KEY 삭제 옵션: ON DELETE CASCADE
-- 기존 FK 삭제
ALTER TABLE emp_cons
DROP constraint FK_EMP_CONS_DEPT;

-- 새로 생성
ALTER TABLE emp_cons
ADD constraint FK_EMP_CONS_DEPT
FOREIGN KEY (DEPTNO)
REFERENCES dept_cons(deptno)
ON DELETE CASCADE;

-- 부모 테이블 데이터 삭제 -> 20번 부서 삭제
DELETE FROM DEPT_CONS
WHERE deptno = 20;

SELECT * FROM EMP_CONS
WHERE deptno = 20;

rollback;

-- FOREIGN KEY 삭제 옵션: ON DELETE SET NULL
-- 기존 FK 삭제
ALTER TABLE emp_cons
DROP constraint FK_EMP_CONS_DEPT;

-- 새로 생성
ALTER TABLE emp_cons
ADD constraint FK_EMP_CONS_DEPT
FOREIGN KEY (DEPTNO)
REFERENCES dept_cons(deptno)
ON DELETE SET NULL;

-- 부모 테이블 데이터 삭제 -> 20번 부서 삭제
DELETE FROM DEPT_CONS
WHERE deptno = 20;

SELECT * FROM EMP_CONS
WHERE deptno = 20;

-- UNIQUE 제약 조건 부여: email UNIQUE
-- email 컬럼 생성
ALTER TABLE EMP_CONS
ADD EMAIL VARCHAR2(320);

SELECT * FROM EMP_CONS;

-- UNIQUE 제약 조건 부여
ALTER TABLE EMP_CONS
ADD CONSTRAINT UM_EMP_CONS_EMAIL
UNIQUE(email);

SELECT * FROM EMP_CONS;

--SMITH: 7369
SELECT * FROM EMP_CONS
 WHERE empno = 7369;

UPDATE EMP_CONS
   SET email = 'jamesol@paran.com'
 WHERE empno = 7369;

--ALLEN: 7499
SELECT * FROM EMP_CONS
 WHERE empno = 7499;

UPDATE EMP_CONS
   SET email = 'jamesol@paran.com'
 WHERE empno = 7499;

 rollback;
