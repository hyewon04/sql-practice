col "사원명" for a12
SELECT ename            as "사원명",
       sal              as "월급",
       sal + 100 * 12   as result1,
       (sal + 100) * 12 as result2
    FROM emp;