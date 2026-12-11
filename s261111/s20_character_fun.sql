SELECT SUBSTR('ABCDE',3,2) "S_3_2",
       SUBSTR('ABCDE',-4,2) "S_-4_2",
       SUBSTR('ABCDE', -3,24) "S_-3_24"
  FROM dual;