col tel for a8
col loc for a12
SELECT name,
       SUBSTR(tel,1,(INSTR(tel,')') - 1)) AS tel,
       DECODE(SUBSTR(tel,1,(INSTR(tel,')') - 1))
                        ,'02','서울'   
                        ,'031','경기도'   
                        ,'033','강원도'   
                        ,'043','충청북도'   
                        ,'042','대전광역시'   
                        ,'041','충청남도'   
                        ,'054','경상북도'   
                        ,'055','경상남도'   
                        ,'053','대구'   
                        ,'052','울산'   
                        ,'063','전라북도'   
                        ,'061','전라남도'  
                        ,'051','부산광역시'  
                    ) AS loc
  FROM student
 WHERE deptno1 = 101;