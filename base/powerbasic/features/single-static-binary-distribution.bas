' Emits a single standalone executable with zero external runtime DLLs
#COMPILE EXE "hello.exe"
#DIM ALL

FUNCTION PBMAIN() AS LONG
  STDOUT "Hello, Ada!"
END FUNCTION
