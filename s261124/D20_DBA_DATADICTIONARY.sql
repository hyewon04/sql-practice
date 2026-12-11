-- 전체 테이블 조회
SELECT t1.owner,
       t1.TABLE_NAME
  FROM DBA_TABLES t1
 ORDER BY 1,2;