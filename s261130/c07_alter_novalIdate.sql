-- 실습 테이블 데이터 확인
SELECT * FROM t_novalidate;
SELECT * FROM t_validate;
SELECT * FROM t_enable;
--------------------------------

SELECT * FROM t_novalidate;
-- 기존 상태 중복 데이터 허용하지 않음 
INSERT INTO T_NOVALIDATE (NO,
    NAME
   ) VALUES ( 1, 'DDD');

-- DISABLE NOVALIDATE: SYS_C008676
ALTER TABLE t_novalidate
DISABLE NOVALIDATE CONSTRAINT SYS_C008676;

-- DISABLE NOVALIDATE 실행 후 
INSERT INTO T_NOVALIDATE (NO,
    NAME
   ) VALUES ( 1, 'DDD');
---------------------------------

SELECT * FROM t_validate;
-- 기존 상태 NULL 허용하지 않음 (NOT NULL상태)
INSERT INTO T_VALIDATE (NO,
    NAME
   ) VALUES ( 4, NULL);

-- DISABLE VALIDATE: TV_NAME_NN
ALTER TABLE t_validate
DISABLE VALIDATE CONSTRAINT TV_NAME_NN;

rollback;

-- DISABLE VALIDATE: 살행 후
INSERT INTO T_VALIDATE (NO,
    NAME
   ) VALUES ( 4, NULL);