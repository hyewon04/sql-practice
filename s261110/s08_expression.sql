col "사원명" for a12
SELECT ename     as "사원명",
       sal       as "월급",
       sal + 100 as "인상급여",
       sal * 12  as "연봉",
       sal * 1.1 as "10% 인상"
    FROM emp;