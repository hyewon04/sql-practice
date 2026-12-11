-- 테이블 확인
SELECT * FROM professor;
SELECT * FROM department;

-- 
SELECT t1.profno,
       t1.name AS prof_name,
       TO_CHAR(t1.hiredate, 'YYYY-MM-DD') AS hiredate,
       t2.dname AS dept_name
  FROM professor t1
  JOIN department t2
    ON t1.deptno = t2.deptno
 WHERE (t1.deptno, hiredate) IN(
    SELECT deptno,
           MIN(hiredate)
      FROM professor 
     GROUP BY deptno
 );