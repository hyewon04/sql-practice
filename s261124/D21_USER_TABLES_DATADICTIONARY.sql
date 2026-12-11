SELECT t1.table_name,
       t1.num_rows,
       t1.blocks,
       t1.last_analyzed
  FROM user_tables t1
 WHERE t1.table_name = 'EMP'
;

--USER_TAB_COLULMNS - 컬럼 정보
SELECT t1.column_id,
       t1.column_name,
       t1.data_type,
       t1.data_length,
       t1.data_scale,
       t1.nullable
  FROM USER_TAB_COLUMNS t1
 WHERE t1.table_name = 'EMP'
;

--USER_TAB_COLULMNS - NOT COLUMNS
SELECT t1.column_id,
       t1.column_name,
       t1.data_type,
       t1.data_length,
       t1.data_scale,
       t1.nullable
  FROM USER_TAB_COLUMNS t1
 WHERE t1.table_name = 'EMP'
   AND t1.nullable = 'N'
;

--USER_TAB_COLULMNS - NOT COLUMNS
SELECT t1.column_id,
       t1.column_name,
       t1.data_type,
       t1.data_length,
       t1.data_scale,
       t1.nullable,
       t1.data_default
  FROM USER_TAB_COLUMNS t1
 WHERE t1.data_length > 0 
;

-- EMP 테이블 제약 조건 조회
SELECT t1.CONSTRAINT_NAME,
       t1.CONSTRAINT_TYPE,
       t1.STATUS
  FROM USER_CONSTRAINTS t1
 WHERE TABLE_NAME = 'EMP';

 -- 기본키 제약 조건 조회
SELECT t1.TABLE_NAME,
       t1.CONSTRAINT_NAME,
       t1.CONSTRAINT_TYPE,
       t1.STATUS
  FROM USER_CONSTRAINTS t1;