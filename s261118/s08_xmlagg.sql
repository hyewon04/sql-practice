col xmlelement for a60
SELECT deptno,
       XMLAGG(
            XMLELEMENT("name", ename) 
            ORDER by ename
       ).EXTRACT('//text()').getclobval() as emp_list
  FROM emp 
 GROUP BY deptno
 ORDER BY deptno;