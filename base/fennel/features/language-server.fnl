;; The `fennel-ls` language server provides live hover signatures, docstrings,
;; and go-to-definition across editors (`(greet name)` -> string).
(fn greet [name]
  "Return a personalized greeting for `name`."
  (.. "Hello, " name "!"))

(print (greet "Ada"))
