col job_desc for a10
SELECT empno,
       deptno,
       job,
       DECODE(deptno,10,
              DECODE(job,'MANAGER','회계관리자','일반사원'),
                     DECODE(deptno,20,
                     DECODE(job,'ANALYST','연구분석가','일반사원'),'일반사원'))
                     AS job_desc
  FROM emp;