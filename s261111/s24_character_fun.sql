col org for a30
col "LTRIM" for a30
col "RTRIM" for a30
col "TRIM" for a30
SELECT ' ¿À´ÃÀº Áñ°Å¿î ¸ñ¿äÀÏ ÇÏ·ç Àü ' org,
      LTRIM(' ¿À´ÃÀº Áñ°Å¿î ¸ñ¿äÀÏ ÇÏ·ç Àü ') "LTRIM",
      RTRIM(' ¿À´ÃÀº Áñ°Å¿î ¸ñ¿äÀÏ ÇÏ·ç Àü_','_') "RTRIM",
      TRIM(' ¿À´ÃÀº Áñ°Å¿î ¸ñ¿äÀÏ ÇÏ·ç Àü ') "TRIM"
  FROM dual;