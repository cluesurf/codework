MODULE FloatingPoint;

  PROCEDURE CircleArea* (radius: REAL): REAL;
  BEGIN
    RETURN 3.141592653589793 * radius * radius
  END CircleArea;

  PROCEDURE InspectSpecials* (OUT area: REAL; OUT nanNotEq: BOOLEAN);
    VAR zero, posInf, notNum: REAL;
  BEGIN
    area := CircleArea(2.5);
    zero := 0.0;
    posInf := 1.0 / zero;
    notNum := zero / zero;
    nanNotEq := (posInf > 0.0) & (notNum # notNum)
  END InspectSpecials;

END FloatingPoint.
