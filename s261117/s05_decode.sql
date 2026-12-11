SELECT ename,
       deptno,
       DECODE(deptno,10,'ACCOUNTING','UNKNOWN') dname
  FROM emp 
 ORDER BY deptno;