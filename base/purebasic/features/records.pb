EnableExplicit

Structure Book
  title.s
  pages.i
EndStructure

Procedure.s FormatBook(*b.Book)
  ProcedureReturn *b\title + " (" + Str(*b\pages) + " pages)"
EndProcedure

Define sicp.Book
sicp\title = "SICP" : sicp\pages = 657
Debug FormatBook(@sicp)
