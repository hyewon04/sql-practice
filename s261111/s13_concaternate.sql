col emp_info for a30
SELECT ename || '의 급여는 '
       || sal || '입니다.' AS emp_info
  FROM emp;