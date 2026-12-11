-- ANSI
SELECT A.name,
       B.name
  FROM cat_a A INNER JOIN cat_b B 
    ON A.no = b.no;

-- ORACLE
SELECT A.name,
       b.name
  FROM cat_a A, cat_b B 
 WHERE A.no = b.no;
  