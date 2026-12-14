OBJECT csv
ENDOBJECT
PROC format(x) OF csv IS '1,2'

OBJECT tsv
ENDOBJECT
PROC format(x) OF tsv IS '1\t2'

PROC main()
  DEF c:csv, t:tsv
  WriteF('\s | \s\n', c.format(1), t.format(1))
ENDPROC
