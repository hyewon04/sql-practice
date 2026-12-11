SELECT ROWNUM AS row_no,
       CEIL(ROWNUM/3) AS grp_no,
       ename,
       deptno
  FROM emp;