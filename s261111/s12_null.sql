SELECT ename,
       empno,
       sal,
       comm
  FROM emp 
  WHERE comm IS NOT NULL;