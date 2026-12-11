-- TRUNCATE TABLE dept_dml;

--ITAS
INSERT INTO dept_dml(deptno, dname, loc)
SELECT deptno, dname, loc
  FROM dept;