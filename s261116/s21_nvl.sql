select NVL2(100,  '값 있음', '값없음') as result1,
       NVL2(NULL,  '값 있음', '값없음') as result2
 FROM dual;
 