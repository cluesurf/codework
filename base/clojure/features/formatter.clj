;; Format in place with cljfmt: cljfmt fix src/
;; Canonical two-space indentation for forms and definitions:
(ns format-demo)

(defn greet [person-name]
  (str "Hello, " person-name "!"))

(println (greet "Ada"))
