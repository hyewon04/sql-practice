-- ORACLE 방식
-- SELECT t1.name stud_name,
--        t2.name prof_name
--   FROM student t1, professor t2
--  WHERE t1.profno =  t2.profno(+)
-- UNION
-- SELECT t1.name stud_name,
--        t2.name prof_name
--   FROM student t1, professor t2
--  WHERE t1.profno(+) =  t2.profno
-- ;

-- ANSI JOIN 방식
SELECT t1.name stud_name,
       t2.name prof_name
  FROM student t1
  FULL OUTER JOIN professor t2
    ON t1.profno =  t2.profno
;