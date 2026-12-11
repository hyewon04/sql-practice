-- 사번이 짝수인 사원들만 출력
SELECT empno,  
       ename,
       MOD(empno,2) reminder
  from emp 
 WHERE MOD(empno,2) = 0;