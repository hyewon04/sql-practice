column ename    format a8
col    sal      for 999,999.00
col	   hiredate for a10
SELECT ename,
	   sal,
	   TO_CHAR (hiredate, 'YYYY-MM-DD') AS hiredate
	FROM emp;