DATABASE lexicon

MAIN
  DEFINE word VARCHAR(20)
  DEFINE total_len INTEGER

  LET total_len = 0
  DECLARE word_curs CURSOR FOR
    SELECT text FROM words
  FOREACH word_curs INTO word
    LET total_len = total_len + LENGTH(word)
  END FOREACH
  DISPLAY total_len
END MAIN
