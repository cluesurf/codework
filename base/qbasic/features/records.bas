TYPE Book
  Title AS STRING * 20
  Pages AS INTEGER
END TYPE

DIM item AS Book
item.Title = "SICP"
item.Pages = 657
PRINT RTRIM$(item.Title) + " (" + LTRIM$(STR$(item.Pages)) + " pages)"
