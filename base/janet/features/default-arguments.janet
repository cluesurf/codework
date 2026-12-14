(defn greet [name &opt punctuation]
  (default punctuation "!")
  (string "Hello, " name punctuation))

(print (greet "Ada"))      # Hello, Ada!
(print (greet "Ada" "?"))  # Hello, Ada?
