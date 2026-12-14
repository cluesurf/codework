# Execute directly with zero prior compile or link step:
#   janet source-interpretation.janet
(defn greet [name]
  (string "Hello, " name "!"))

(print (greet "Ada")) # Hello, Ada!
