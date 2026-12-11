col stud_name for a20
col prof_name for a20

-- ANSI
SELECT t1.name stud_name,
       t2.name prof_name
  FROM student t1 
 INNER JOIN professor t2
    ON t1.profno = t2.profno;
    
-- ORACLE
SELECT t1.name stud_name,
       t2.name prof_name
  FROM student t1, professor t2
 WHERE t1.profno = t2.profno;