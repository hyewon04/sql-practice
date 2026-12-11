-- ANSI
SELECT t1.profno,
       t1.name,
       t1.hiredate,
       COUNT(t2.profno) "COUNT"
  FROM professor t1
 LEFT OUTER JOIN professor t2
    ON t1.hiredate > t2.hiredate
 GROUP BY t1.profno, t1.name, t1.hiredate
 ORDER BY t1.hiredate;
 
-- ORACLE
SELECT t1.profno,
       t1.name,
       t1.hiredate,
       COUNT(t2.profno) "COUNT"
  FROM professor t1, professor t2
 WHERE t1.hiredate > t2.hiredate(+)
 GROUP BY t1.profno, t1.name, t1.hiredate
 ORDER BY t1.hiredate;
  