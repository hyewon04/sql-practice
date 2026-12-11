col comm_status for a12
-- CASE 사용
SELECT empno, 
       ename, 
       sal, 
       comm,
       CASE 
            WHEN comm = 0 THEN '지급액 없음'
            WHEN comm > 0 THEN '지급 완료'
            WHEN comm IS NULL THEN '미지급'
       END AS comm_status  
  FROM emp;
  
-- DECODE()사용
SELECT empno, 
       ename, 
       sal, 
       comm,
       DECODE(comm,0,'지급액 없음',
              DECODE(SIGN(comm),1,'지급 완료','미지급')) AS comm_status  
  FROM emp;
  
