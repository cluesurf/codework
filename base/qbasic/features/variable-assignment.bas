DECLARE FUNCTION UpdateScore% ()
PRINT UpdateScore%()
END

FUNCTION UpdateScore% ()
  DIM score AS INTEGER
  score = 10
  score = score + 15
  score = 40
  UpdateScore% = score
END FUNCTION
