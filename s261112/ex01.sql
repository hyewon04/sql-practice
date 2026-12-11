col ename for a12
col sal_grade for a10
SELECT empno,  
       ename,
       sal,
       (FLOOR(sal/1000) + 1) || 'µî±Þ' AS sal_grade
  from emp 
 ORDER BY sal;