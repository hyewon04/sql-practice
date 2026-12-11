-- 테이블 확인
SELECT * FROM student;

SELECT name,
       grade,
       weight
  FROM student
 WHERE weight < ALL(
    SELECT weight
      FROM student 
    WHERE grade = 2
 );
