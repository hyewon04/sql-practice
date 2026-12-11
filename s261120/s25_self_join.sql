-- ANSI
SELECT e.empno,
       e.ename,
       e.mgr,
       NVL(m.ename,'관리자 없음') msg_name
  FROM emp e
  LEFT OUTER JOIN emp m 
     ON e.mgr = m.empno
 ORDER BY e.empno;
 
-- ORACLE
SELECT e.empno,
       e.ename,
       e.mgr,
       NVL(m.ename,'관리자 없음') msg_name
  FROM emp e, emp m 
 WHERE e.mgr = m.empno(+)
 ORDER BY e.empno;