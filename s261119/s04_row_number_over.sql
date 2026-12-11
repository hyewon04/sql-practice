SELECT empno,
       ename,
       sal,
       deptno,
       ROW_NUMBER() OVER(
        ORDER BY sal DESC
       ) AS row_number_rank,
       rowid
  FROM emp;