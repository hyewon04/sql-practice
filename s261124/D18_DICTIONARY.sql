-- 현재 사용자가 소유한 테이블 조회
select t1.TABLE_NAME
  from user_tables t1
 order by t1.TABLESPACE_NAME;

 