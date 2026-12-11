col xmlelement for a25
SELECT deptno,
       ename,
       XMLELEMENT("name", ename) as xmlelement
  FROM emp 
 ORDER by deptno, ename
 ;