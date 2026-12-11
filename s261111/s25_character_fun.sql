col REPLACE_STR for a20
SELECT ename,
       REPLACE(ename,SUBSTR(ename,1,2),'**') REPLACE_STR
  FROM emp 
 WHERE deptno = 10;