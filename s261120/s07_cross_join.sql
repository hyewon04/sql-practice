-- SELECT COUNT(*) FROM emp;
-- SELECT COUNT(*) FROM dept;

-- SELECT e.empno,
--        e.ename,
--        e.deptno as emp_deptno,
--        d.deptno as dept_deptno,
--        d.dname
--   FROM emp E 
--  CROSS JOIN dept D 
--  ORDER BY e.empno, d.deptno;

-- SELECT COUNT(*) row_cnt
--   FROM emp e 
--  CROSS JOIN dept d;
 
SELECT e.empno,
       e.ename,
       e.deptno as emp_deptno,
       d.deptno as dept_deptno,
       d.dname
  FROM emp e
 INNER JOIN dept d
    ON e.deptno = d.deptno
 ORDER BY e.empno, d.deptno;