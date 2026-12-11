--현재 사용자가 접근 가능한 테이블 조회
SELECT owner, table_name
  FROM ALL_TABLES
 ORDER BY owner, table_name;