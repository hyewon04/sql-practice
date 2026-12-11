col dname for a15
col loc for a15
SELECT e.empno,
       e.ename,
       e.deptno,
       d.dname,
       d.loc
  FROM emp e,dept d
 WHERE e.deptno = d.deptno; 
