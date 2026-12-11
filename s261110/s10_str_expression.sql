col emp_name for a25
col message for a25
SELECT ename,
       ename|| '사원'            AS emp_name,
       ename|| '의 급여는' || sal AS message
    FROM emp;