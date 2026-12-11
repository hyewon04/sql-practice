col SUN for 99
col MON for 99
col TUE for 99
col WED for 99
col THU for 99
col FRI for 99
col SAT for 99

SELECT SUN, MON, TUE, WED, THU, FRI, SAT
  FROM (
    SELECT weekno, TO_NUMBER(dayno) dayno, day_of_week
      FROM ecal
     WHERE year = 2025
       and month = 12
     ORDER BY weekno, dayno
  )
  PIVOT(
    MIN(dayno)
    FOR day_of_week
    IN(  
         'SUN' as SUN
        ,'MON' as MON
        ,'TUE' as TUE
        ,'WED' as WED
        ,'THU' as THU
        ,'FRI' as FRI
        ,'SAT' as SAT
    )
  );