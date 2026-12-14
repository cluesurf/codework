;; Canonical indentation and spacing produced deterministically by `fnlfmt`:
;;   fnlfmt --fix formatter.fnl
(fn greet [name]
  (.. "Hello, " name "!"))

(print (greet "Ada"))
