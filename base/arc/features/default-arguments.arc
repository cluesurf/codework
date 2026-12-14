(def greet (name (o punctuation "!"))
  (string "Hello, " name punctuation))

(prn (greet "Ada"))
(prn (greet "Ada" "?"))
