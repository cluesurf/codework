MAIN
  DEFINE greeting CHAR(40)
  DEFINE newline CHAR(1)

  LET newline = ASCII 10
  LET greeting = 'Hello, "world"', newline
  DISPLAY greeting CLIPPED
  DISPLAY LENGTH(greeting)
END MAIN
