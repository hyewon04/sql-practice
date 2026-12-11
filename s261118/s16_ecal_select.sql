SELECT year,
           month,
           DAYNO,
           WEEKNO,
           DAY_OF_WEEK
      FROM ecal
     WHERE year = 2025
       AND month = 12;
