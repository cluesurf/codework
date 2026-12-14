BEGIN
  INTEGER TEMP;
  STRING(4) TIER;

  TEMP := 22;
  TIER := IF TEMP >= 30 THEN "hot "
          ELSE IF TEMP >= 15 THEN "mild"
          ELSE "cold";
  WRITE(TIER)
END.
