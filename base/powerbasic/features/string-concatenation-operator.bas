#COMPILE EXE
#DIM ALL

FUNCTION PBMAIN() AS LONG
  LOCAL firstName, lastName, fullName AS STRING
  firstName = "Ada"
  lastName = "Lovelace"
  fullName = firstName & " " & lastName
  STDOUT fullName
END FUNCTION
