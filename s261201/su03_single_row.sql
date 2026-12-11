-- 테이블 확인
SELECT * FROM professor;
SELECT * FROM department;

-- 문제 풀이
SELECT t1.name AS prof_name,
       TO_CHAR(t1.hiredate, 'YYYY-MM-DD') hiredate,
       t2.dname AS dept_name
  FROM professor t1
 INNER JOIN department t2
    ON t1.deptno = t2.deptno
 WHERE t1.hiredate > (
    SELECT hiredate
      FROM professor 
     WHERE name = 'Meg Ryan'
 );