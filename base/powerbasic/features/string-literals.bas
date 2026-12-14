#COMPILE EXE
#DIM ALL

FUNCTION PBMAIN() AS LONG
  LOCAL greeting AS STRING
  greeting = "Hello, ""world""" & $LF
  STDOUT greeting
  STDOUT "length=" & FORMAT$(LEN(greeting))
END FUNCTION
