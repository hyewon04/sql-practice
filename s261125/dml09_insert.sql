-- Oracle 26ai
INSERT INTO dept_dml(
    deptno,
    dname,
    loc
)
VALUES
(11, 'PYTHON','SEOUL'),
(12,'DARABASE','INCHEON'),
(13, 'ANALYSIS', 'BUSAN')
;

SELECT * FROM dept_dml
WHERE deptno IN(11,12,13);