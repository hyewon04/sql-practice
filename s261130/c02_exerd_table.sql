/* 교육용 사원 */
DROP TABLE ed_emp2 
	CASCADE CONSTRAINTS;

/* 부서명 */
-- DROP TABLE dept_cons 
-- 	CASCADE CONSTRAINTS;

/* 교육용 사원 */
CREATE TABLE ed_emp2 (
	emp_no NUMBER(4) NOT NULL, /* 사원번호 */
	name NVARCHAR2(19) NOT NULL, /* 이름 */
	jumin CHAR(13)  NOT NULL, /* 주민번호 */
	loc_code NUMBER(1), /* 지역코드 */
	dept_no NUMBER(2) /* 부서명 */
);

COMMENT ON TABLE ed_emp2 IS '교육용 사원';

COMMENT ON COLUMN ed_emp2.emp_no IS '사원번호';

COMMENT ON COLUMN ed_emp2.name IS '이름';

COMMENT ON COLUMN ed_emp2.jumin IS '주민번호';

COMMENT ON COLUMN ed_emp2.loc_code IS '지역코드';

COMMENT ON COLUMN ed_emp2.dept_no IS '부서명';

CREATE UNIQUE INDEX PK_ed_emp2
	ON ed_emp2 (
		emp_no ASC
	);

CREATE UNIQUE INDEX UIX_ed_emp2
	ON ed_emp2 (
		jumin ASC
	);

ALTER TABLE ed_emp2
	ADD
		CONSTRAINT PK_ed_emp2
		PRIMARY KEY (
			emp_no
		);

ALTER TABLE ed_emp2
	ADD
		CONSTRAINT UK_ed_emp2
		UNIQUE (
			jumin
		);

ALTER TABLE ed_emp2
	ADD
		CONSTRAINT CHK_ED_EMP2_LOC_CODE
		CHECK (loc_code <5);

/* 부서명 */
CREATE TABLE dept_cons (
	dept_no NUMBER(2) NOT NULL, /* 부서명 */
	dname  VARCHAR2(14), /* 부서번호 */
	loc VARCHAR2(13) /* 지역 */
);

COMMENT ON TABLE dept_cons IS '부서명';

COMMENT ON COLUMN dept_cons.dept_no IS '부서명';

COMMENT ON COLUMN dept_cons.dname  IS '부서번호';

COMMENT ON COLUMN dept_cons.loc IS '지역';

CREATE UNIQUE INDEX PK_dept_cons
	ON dept_cons (
		dept_no ASC
	);

ALTER TABLE dept_cons
	ADD
		CONSTRAINT PK_dept_cons
		PRIMARY KEY (
			dept_no
		);

ALTER TABLE ed_emp2
	ADD
		CONSTRAINT FK_dept_cons_TO_ed_emp2
		FOREIGN KEY (
			dept_no
		)
		REFERENCES dept_cons (
			dept_no
		);


DROP TABLE DEPT_CONS;

-- dept CTAS
CREATE TABLE DEPT_CONS
AS
SELECT * FROM dept;

-- dept_cons의 pk 생성
ALTER TABLE dept_cons
ADD CONSTRAINT pk_dept_cons
PRIMARY KEY(deptno);