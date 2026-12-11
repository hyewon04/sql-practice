SELECT MOD(10,3) AS mod_result,
       ABS(-3)   AS abs_result,
       SIGN(-15) AS sign_negative,
       SIGN(0)   AS sign_z,
       SIGN(15)  AS sign_positive
  FROM dual;