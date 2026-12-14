  PROGRAM
  MAP
Describe PROCEDURE(LONG val),STRING
Describe PROCEDURE(STRING val),STRING
Describe PROCEDURE(LONG firstVal, LONG secondVal),STRING
  END

  CODE
  MESSAGE(Describe(7) & ' | ' & Describe('Ada') & ' | ' & Describe(3, 4))

Describe PROCEDURE(LONG val)
  CODE
  RETURN 'int: ' & val

Describe PROCEDURE(STRING val)
  CODE
  RETURN 'text: ' & CLIP(val)

Describe PROCEDURE(LONG firstVal, LONG secondVal)
  CODE
  RETURN 'pair: ' & (firstVal + secondVal)
