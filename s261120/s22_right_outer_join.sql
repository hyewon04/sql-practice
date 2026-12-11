SELECT t1.name stud_name,
       t2.name prof_name
  FROM professor t2
  RIGHT OUTER JOIN student t1
     ON t1.profno = t2.profno;