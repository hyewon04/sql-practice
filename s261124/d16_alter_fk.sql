-- emp_alter DEPTNO -> dept DEPTNO

ALTER TABLE emp_alter
ADD CONSTRAINT fk_emp_alter_dept
FOREIGN KEY (deptno)
REFERENCES dept(deptno);