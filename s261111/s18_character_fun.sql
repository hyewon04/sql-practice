-- UPPER()	문자열을 대문자로 변환
-- LOWER()	문자열을 소문자로 변환
-- INITCAP()	각 단어의 첫 문자를 대문자로 변환
SELECT ename,
       LOWER(ename) lower_name,
       INITCAP(ename) initcap_name,
       UPPER(LOWER(ename)) upper_name
  FROM emp 
 WHERE deptno = 20;