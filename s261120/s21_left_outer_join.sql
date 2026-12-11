col dname for a12 
-- ORACLE LEFT OUTER JOIN
SELECT t1.deptno,
       t1.dname,
       t2.empno,
       t2.ename,
       sal
  FROM dept t1, emp t2
 WHERE t1.deptno = t2.deptno(+)
   AND t2.deptno(+) = 20
 ;