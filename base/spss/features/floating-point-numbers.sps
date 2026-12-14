INPUT PROGRAM.
  COMPUTE radius = 2.5.
  COMPUTE circle_area = 3.141592653589793 * radius * radius.
  COMPUTE div_zero = 1.0 / 0.0.
  COMPUTE zero_zero = 0.0 / 0.0.
  COMPUTE bad_eq = (zero_zero = zero_zero).
  END CASE.
  END FILE.
END INPUT PROGRAM.
FORMATS circle_area (F18.15).
LIST VARIABLES=circle_area div_zero zero_zero bad_eq.
EXECUTE.
