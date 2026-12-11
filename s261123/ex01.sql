col stu_name for a25
col dept_name for a32

-- ANSI
SELECT t1.name as stu_name,
       t1.deptno1,
       t2.dname as dept_name
  FROM student t1
 INNER JOIN department t2
    ON t1.deptno1 = t2.deptno
 ORDER BY studno;
    
-- ORACLE
SELECT t1.name as stu_name,
       t1.deptno1,
       t2.dname as dept_name
  FROM student t1, department t2
 WHERE t1.deptno1 = t2.deptno
 ORDER BY studno;
