-- Student 테이블과 Department 테이블을 사용하여 'Anthony Hopkins'
-- 학생과 1전공(deptno1)이 동일한 학생들의 이름과 1전공 이름을 출력하세요.

-- 테이블 확인
SELECT * FROM Student;
SELECT * FROM Department;

-- 문제 풀이
SELECT t1.name,
       t1.deptno1,
       t2.dname
  FROM student t1
 INNER JOIN department t2
ON t1.deptno1 = t2.deptno
 WHERE t1.deptno1 = (
    SELECT deptno1
      FROM Student
      WHERE name = 'Anthony Hopkins'
 );





