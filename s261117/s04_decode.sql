SELECT ename,
       deptno,
       DECODE(deptno,10,'ACCOUNTING') dname
  FROM emp 
 ORDER BY deptno;