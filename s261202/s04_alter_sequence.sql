-- 기존 시퀀스
-- CREATE SEQUENCE PCWK_SEQ
--  START WITH 1
--  INCREMENT BY 1
--  NOCYCLE 
--  CACHE 20;

-- 증가값 변경 -> 10씩 증가하도록 변경 
ALTER SEQUENCE PCWK_SEQ
      INCREMENT BY 10;

SELECT PCWK_SEQ.NEXTVAL FROM dual;

-- 시퀀스 시작값 재설정 -> 시작번호를 100으로 설정
ALTER SEQUENCE PCWK_SEQ
  RESTART START WITH 100;

SELECT PCWK_SEQ.NEXTVAL FROM dual;

-- 시퀀스 삭제 
DROP sequence PCWK_SEQ;