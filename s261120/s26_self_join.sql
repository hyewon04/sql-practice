col emp_name for a10
col mgr_name for a10
SELECT e.ename as emp_name,
       e.sal as emp_sal,
       m.ename as mgr_name,
       m.sal as mgr_sal
  FROM emp e
  INNER JOIN emp m 
     ON e.mgr = m.empno
 WHERE e.sal > m.sal
 ORDER BY e.empno;