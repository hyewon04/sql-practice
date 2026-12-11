-- ANSI
SELECT A.name,
       B.name,
       C.name
  FROM cat_a A 
 CROSS JOIN cat_b B
 CROSS JOIN cat_c C;


-- ORACLE
SELECT A.name,
       B.name,
       C.name
  FROM cat_a A, cat_b B, cat_c C;