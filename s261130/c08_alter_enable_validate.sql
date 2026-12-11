-- 실습 사용 테이블
DESC t_enable;
SELECT * FROM t_enable;

-- 데이터 입력
INSERT INTO t_enable VALUES (1,'AAA');
INSERT INTO t_enable VALUES (2,'BBB');
COMMIT;

-- 기존 데이터: 오류 발생
INSERT INTO t_enable VALUES (3,NULL);

-- TE_NAME_NN 제약조건 DISABLE
ALTER TABLE t_enable 
DISABLE CONSTRAINT TE_NAME_NN;
-- 데이터 재 입력: 실행 됨
INSERT INTO t_enable VALUES (3,NULL);

-- T_ENABLE -> ENABLE VALIDATE 변경
ALTER TABLE T_ENABLE
ENABLE VALIDATE CONSTRAINT TE_NAME_NN;

---------------------------------------------------------------

--STEP 1. EXCEPTION 테이블 생성 -- 파일 위치 경로 컴퓨터마다 다름
@C:\app\PC26\product\26ai\dbhomeFree\rdbms\admin\utlexcpt.sql
-- Table EXCEPTIONS created.

--STEP 2. 테스트용 테이블(tt550)을 5보다 크 값만 오도록 제약 조건을 가지도록 생성
CREATE TABLE tt550(
    no NUMBER CONSTRAINT CK_TT550_NO CHECK(NO > 5)
);
-- Table TT550 created.

--STEP 3. SCOTT.tt550 테이블의 CHECK 속성을 사용 안함으로 변경
ALTER TABLE SCOTT.tt550
DISABLE CONSTRAINT CK_TT550_NO;
--Table SCOTT.TT550 altered.

--STEP 4. SCOTT.tt550 테이블의 5보다 작은 값도 함께 입력
INSERT INTO SCOTT.tt550 VALUES(6);
INSERT INTO tt550 VALUES(7);
-- 문제 발생
INSERT INTO tt550 VALUES(1);
SELECT * FROM TT550;
COMMIT;


--STEP 5. 제약 조건을 사용하므로 변경하면서 EXCEPTIONS table을 사용하게 설정 
ALTER TABLE tt550 
ENABLE VALIDATE CONSTRAINT CK_TT550_NO
EXCEPTIONS INTO scott.exceptions;
-- ORA-02293: cannot validate (SCOTT.CK_TT550_NO) - check constraint violated

-- STEP 6.EXCEPTIONS TABLE 조회
SELECT * FROM EXCEPTIONS;

SELECT ROWID, NO FROM TT550
  WHERE ROWID IN (SELECT row_id from EXCEPTIONS);

-- STEP.7 문제가 되는 부분을 정상적인 값으로 변경 
UPDATE tt550 
   SET NO = 8
 WHERE ROWID = 'AAASeMAAAAAAAcvAAC';

-- STEP 8. 제약 조건 다시 활성화
-- STEP 9. 제약 조건을 사용하므로 변경하면서 EXCEPTIONS table을 사용하게 설정 합니다.
ALTER TABLE tt550 
ENABLE VALIDATE CONSTRAINT CK_TT550_NO
EXCEPTIONS INTO scott.EXCEPTIONS;

--STEP 10. 제약조건 활성화 확인
INSERT INTO tt550 VALUES(1);