(fn format-summary [entry]
  (string.format "%s: %d" entry.name entry.score))

(print (format-summary {:name "Ada" :score 95}))
