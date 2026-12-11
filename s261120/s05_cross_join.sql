--ANSI 
SELECT A.name,
       B.name,
       C.name
  FROM cat_a A 
 INNER JOIN cat_b B
    ON A.no = B.no
 INNER JOIN cat_c C
    on A.no = C.no   
;    
   
--ORACLE
SELECT A.name,  
       B.name,
       C.name
  FROM cat_a A, cat_b B, cat_C C
 WHERE A.no = B.no
   AND A.no = C.no
;    