--SELECT *
--  FROM emp 
-- WHERE (job = 'MANAGER' OR job = 'ANALYST')
--   AND sal >= 2500;
   
SELECT *
  FROM emp 
 WHERE job IN ('MANAGER','ANALYST')
   AND sal >= 2500;