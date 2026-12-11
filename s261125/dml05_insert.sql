INSERT INTO dept_dml (deptno, dname, loc)
VALUES (80,'DATA_CENTER',NULL);

SELECT * FROM dept_dml;
COMMIT;

INSERT INTO dept_dml (deptno, dname, loc)
VALUES (90,'AI_CENTER','');

SELECT * FROM dept_dml;
COMMIT;