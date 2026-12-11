col name for a20
col id for a20
col "LPAD" fOR a20
SELECT name,
       id,
       LPAD(id,10,'*') "LPAD"
  FROM student
 WHERE deptno1 = 201;