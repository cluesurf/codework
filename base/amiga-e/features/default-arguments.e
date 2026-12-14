PROC greet(name, punctuation='!')
  DEF buf[64]:STRING
  StringF(buf, 'Hello, \s\s', name, punctuation)
ENDPROC buf

PROC main()
  WriteF('\s\n', greet('Ada'))
  WriteF('\s\n', greet('Ada', '?'))
ENDPROC
