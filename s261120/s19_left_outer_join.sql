-- EQUI JOIN : 15건 (학생 총 건수는 20건)
-- SELECT t1.name stud_name,
--        t2.name prof_name
--   FROM student t1
--  INNER JOIN professor t2
--     ON t1.profno = t2.profno ;

-- ANSI LEFT OUTER JOIN
SELECT t1.name stud_name,
       t2.name prof_name
  FROM student t1
  LEFT OUTER JOIN professor t2
    ON t1.profno = t2.profno ;
    
-- ORACLE LEFT OUTER JOIN
SELECT t1.name stud_name,
       t2.name prof_name
  FROM student t1, professor t2
 WHERE t1.profno = t2.profno(+) ;