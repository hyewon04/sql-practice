--SELECT ename || ', it''s '|| job as ename_job
--    from emp;

SELECT ename || q'[, it's]'|| job as ename_job
    from emp;