# `janet-lsp` provides hover documentation, diagnostics, completion, and
# go-to-definition for Janet workspaces over the Language Server Protocol.
(defn greet
  "Return a personalized greeting for `name`."
  [name]
  (string "Hello, " name "!"))

(print (greet "Ada")) # Hello, Ada!
