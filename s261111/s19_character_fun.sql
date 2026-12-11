-- LENGTH()	 문자열의 문자 개수 반환
-- LENGTHB() 문자열의 바이트 수 반환
-- INSTR()	 특정 문자열의 위치 반환
SELECT ename,
       LENGTH(ename) AS "LENGTH",
       LENGTHB(ename) AS "LENGTHB",
       LENGTH('이상무') AS "LENGTH",
       LENGTHB('이상무') AS "LENGTHB",
       INSTR('HELLO','L',1,2) AS "INSTR"
  FROM emp 
 WHERE deptno = 10;