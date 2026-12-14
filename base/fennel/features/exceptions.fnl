(fn parse-positive [text]
  (local parsed (tonumber text))
  (if (and parsed (> parsed 0))
      parsed
      (error (.. "non-positive input: " text))))

(fn safe-positive [text]
  (match (pcall parse-positive text)
    (true value) value
    (false _) 0))

(print (safe-positive "12"))
(print (safe-positive "-4"))
