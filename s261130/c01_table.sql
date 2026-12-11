-- DESC DEPT2;

CREATE TABLE ed_emp2(
    emp_no NUMBER(4)   CONSTRAINT PK_ED_EMP2 PRIMARY KEY,
    name NVARCHAR2(19) CONSTRAINT NN_ED_EMP2_NAME NOT NULL,
    jumin CHAR(13)     CONSTRAINT UQ_ED_EMP2_JUMIN UNIQUE
                       CONSTRAINT NN_ED_EMP2_JUMIN NOT NULL,
    loc_code NUMBER(1) CONSTRAINT CHK_ED_EMP2_LOC_CODE CHECK(loc_code <4),
    dept_no VARCHAR(6) CONSTRAINT FK_ED_EMP2_DEPT2 REFERENCES dept2(dcode) 
);

-- 제약 조건 이름 생략
CREATE TABLE ed_emp2_no_cons_name(
    emp_no NUMBER(4)   PRIMARY KEY,
    name NVARCHAR2(19) NOT NULL,
    jumin CHAR(13)     UNIQUE
                       NOT NULL,
    loc_code NUMBER(1) CHECK(loc_code <4),
    dept_no VARCHAR(6) REFERENCES dept2(dcode) 
);

-- dept CTAS
CREATE TABLE DEPT_CONS
AS
SELECT * FROM dept;

-- emp CTAS
CREATE TABLE EMP_CONS
AS
SELECT * FROM emp;

-- 생성 테이블 확인
SELECT * FROM dept_cons;
SELECT * FROM emp_cons;

-- dept_cons의 pk 생성
ALTER TABLE dept_cons
ADD CONSTRAINT pk_dept_cons
PRIMARY KEY(deptno);

-- emp_cons의 pk 생성
ALTER TABLE emp_cons
ADD CONSTRAINT pk_emp_cons
PRIMARY KEY(empno);

--
DESC dept_cons;


