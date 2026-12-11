col xmlelement for a60
SELECT deptno,
       substr(
        XMLAGG(
            XMLELEMENT("name",',', ename) 
            ORDER by ename
       ).EXTRACT('//text()').getclobval() 
       ,2) as emp_list
  FROM emp 
 GROUP BY deptno
 ORDER BY deptno;