(PROG ((WORDS (QUOTE ("ant" "bear" "cat"))))
  (PRINT
    (FOR WORD IN WORDS SUM (NCHARS WORD))))
