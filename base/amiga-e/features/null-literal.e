PROC displayName(nickname)
  IF nickname = NIL THEN RETURN 'guest'
ENDPROC nickname

PROC main()
  DEF nickname = NIL
  WriteF('\s\n', displayName(nickname))
ENDPROC
