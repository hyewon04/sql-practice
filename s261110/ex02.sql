col "NAME AND JOB" for a40
SELECT ename || '(' || job || ') , ' || ename || q'[']' || job || q'[']' 
    as "NAME AND JOB"
    from emp;