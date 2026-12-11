col MESSAGE for a39
SELECT ename || '의 급여는' ||
       TO_CHAR(sal, '999,999')||'입니다.' as MESSAGE
    FROM emp;