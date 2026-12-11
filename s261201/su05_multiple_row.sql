-- 테이블 확인
SELECT * FROM emp2;

SELECT name,
       position,
       TO_CHAR(pay, '$999,999,999') salary
  FROM emp2
 WHERE pay >ANY (
    SELECT pay
      FROM emp2 
    WHERE position = 'Section head'
 )
 ORDER BY salary DESC;