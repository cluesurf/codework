#COMPILE EXE
#DIM ALL

FUNCTION ComputeScore() AS LONG
  LOCAL score AS LONG
  score = 10
  score = score + 15
  score = 40
  FUNCTION = score
END FUNCTION

FUNCTION PBMAIN() AS LONG
  STDOUT FORMAT$(ComputeScore())
END FUNCTION
