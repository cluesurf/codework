  PROGRAM
  MAP
Greet PROCEDURE(STRING personName, STRING punctuation = '!'),STRING
  END

  CODE
  MESSAGE(Greet('Ada') & ' / ' & Greet('Ada', '?'))

Greet PROCEDURE(STRING personName, STRING punctuation)
  CODE
  RETURN 'Hello, ' & CLIP(personName) & CLIP(punctuation)
