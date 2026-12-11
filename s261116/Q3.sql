col name for a25
SELECT studno,
       name,
       birthday,
       TO_CHAR(birthday,'MM')as birt
  FROM Student
 WHERE TO_CHAR(birthday,'MM') = '01';
-- WHERE birthday LIKE '___01%';