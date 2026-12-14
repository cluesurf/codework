;; clojure-lsp provides hover docs, arity diagnostics, and go-to-definition
;; across Clojure and ClojureScript workspaces over LSP.
(ns lsp-demo)

(defn greet
  "Returns a greeting for `person-name`."
  ^String [^String person-name]
  (str "Hello, " person-name "!"))

(println (greet "Ada"))
