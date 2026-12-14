(fn trim [text]
  (string.match text "^%s*(.-)%s*$"))

(fn split-words [text]
  (icollect [word (string.gmatch text "%S+")]
    word))

(fn capitalize-words [words]
  (table.concat
    (icollect [_ word (ipairs words)]
      (.. (string.upper (string.sub word 1 1))
          (string.sub word 2)))
    " "))

(fn normalize-name [text]
  (-> text
      trim
      split-words
      capitalize-words))

(print (normalize-name " ada lovelace "))
