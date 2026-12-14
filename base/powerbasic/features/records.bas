#COMPILE EXE
#DIM ALL

TYPE BookRecord
  title AS STRING * 32
  pages AS LONG
END TYPE

FUNCTION PBMAIN() AS LONG
  LOCAL book AS BookRecord
  book.title = "SICP"
  book.pages = 657
  STDOUT TRIM$(book.title) & " (" & FORMAT$(book.pages) & " pages)"
END FUNCTION
