(defn greet [name [punctuation "!"]]
  f"Hello, {name}{punctuation}")

(print (greet "Ada"))     ; => Hello, Ada!
(print (greet "Ada" "?")) ; => Hello, Ada?
