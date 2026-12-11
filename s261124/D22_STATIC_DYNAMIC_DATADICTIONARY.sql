
-- step.1 테이블 생성
CREATE TABLE pc_table(
    NO number
);

-- step.2 10만건 데이터 입력
begin
    for i IN 1..100000 LOOP
        INSERT INTO pc_table VALUES (i);
    END LOOP;
    COMMIT;
END;

-- 데이터 입력 확인
SELECT COUNT(*) FROM pc_table;

-- step.3 테이블 딕셔너리 정보 조회
SELECT t1.TABLE_NAME,
       t1.NUM_ROWS,
       t1.blocks
  FROM user_tables t1
 WHERE t1.table_name = 'PC_TABLE';

-- step.4 통계 정보 갱신
ANALYZE TABLE pc_table compute statistics;

-- step.5 테이블 딕셔너리 정보 조회(통rP 갱신 후)
SELECT t1.TABLE_NAME,
       t1.NUM_ROWS,
       t1.blocks
  FROM user_tables t1
 WHERE t1.table_name = 'PC_TABLE';