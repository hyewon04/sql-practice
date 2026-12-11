col stud_name for a20
col prof_name for a20
col dept_name for a40

-- ANSI
SELECT t1.name stud_name,
       t2.name prof_name,
       t3.dname dept_name,
       t1.deptno1
  FROM student t1 
 INNER JOIN professor t2
    ON t1.profno = t2.profno
 INNER JOIN department t3
    ON t1.deptno1 = t3.deptno
 WHERE t1.deptno1 = 101;
    
-- ORACLE
SELECT t1.name stud_name,
       t2.name prof_name,
       t3.dname dept_name,
       t1.deptno1
  FROM student t1, professor t2, department t3
 WHERE t1.profno = t2.profno
   AND t1.deptno1 = t3.deptno
   AND t1.deptno1 = 101;