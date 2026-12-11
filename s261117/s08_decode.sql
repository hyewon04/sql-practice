col name for a20
SELECT name,
       deptno,
       DECODE(deptno,101,
              DECODE(name,'Audie Murphy','BEST!','GOOD'),'') 
              AS dname
  FROM professor;