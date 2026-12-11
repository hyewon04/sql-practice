col A.name for a5
col B.name for a5

-- ANSI
SELECT A.name,
       B.name
  FROM cat_a A CROSS JOIN cat_b B;

-- ORACLE
SELECT A.name,
       b.name
  FROM cat_a A, cat_b B;