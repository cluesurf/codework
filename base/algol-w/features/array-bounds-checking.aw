BEGIN
  INTEGER ARRAY NUMS (1 :: 3);

  INTEGER PROCEDURE READAT (INTEGER VALUE INDEX);
    NUMS(INDEX);

  NUMS(1) := 10;
  NUMS(2) := 20;
  NUMS(3) := 30;
  COMMENT READAT(5) traps at runtime with an array subscript error ;
  WRITE(READAT(3))
END.
