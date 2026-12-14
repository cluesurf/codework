;; Transpile to JavaScript via ClojureScript:
;; clojure -M -m cljs.main -t node -O simple -c greet.main
;; Run emitted JavaScript: node out/main.js
(ns greet.main)

(defn greet [person-name]
  (str "Hello, " person-name "!"))

(defn -main [& _arguments]
  (println (greet "Ada")))
