-- case¸¦ ÀÌ¿ëÇÑ Â¦¼ö, È¦¼ö Ç¥½Ã
SELECT empno,  
       ename,
       CASE
            WHEN MOD(empno,2) = 0 THEN 'Â¦¼ö'
            ELSE 'È¦¼ö'
       END AS odd_even
  from emp 
 ORDER BY empno;