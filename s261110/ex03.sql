col "Name And Sal" for a30
SELECT ename || q'['s sal is $]' || sal
    as "Name And Sal"
    from emp;