  PROGRAM
  MAP
  END
greeting STRING(20)

  CODE
  greeting = 'Hello, "world"<10>'
  IF SUB(CLIP(greeting), LEN(CLIP(greeting)), 1) = '<10>'
    MESSAGE('Ends with line feed: ' & LEN(CLIP(greeting)))
  END
