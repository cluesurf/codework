BEGIN
  STRING(16) GREETING;
  COMMENT Doubled quotes escape a literal quote inside ALGOL W strings ;
  GREETING := "Hello, ""world""";
  WRITE(GREETING);
  WRITE("First char: ", GREETING(0|1))
END.
