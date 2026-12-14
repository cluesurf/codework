-- Links against C wrapper c_abs() in fglusr.c calling libc abs(int).
MAIN
  DEFINE first, second INTEGER

  CALL c_abs(-42) RETURNING first
  CALL c_abs(17) RETURNING second
  DISPLAY first, " ", second
END MAIN
