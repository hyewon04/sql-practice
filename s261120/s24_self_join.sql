-- ANSI
SELECT e.empno,
       e.ename,
       e.mgr,
       m.ename msg_name
  FROM emp e
 INNER JOIN emp m 
     ON e.mgr = m.empno
 ORDER BY e.empno;
 
-- ORACLE
SELECT e.empno,
       e.ename,
       e.mgr,
       m.ename msg_name
  FROM emp e, emp m 
 WHERE e.mgr = m.empno
 ORDER BY e.empno;