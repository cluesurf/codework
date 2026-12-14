OBJECT book
  title:PTR TO CHAR
  pages:LONG
ENDOBJECT

PROC summarize()
  DEF b:book, out[64]:STRING
  b.title := 'SICP'
  b.pages := 657
  StringF(out, '\s (\d pages)', b.title, b.pages)
ENDPROC out
