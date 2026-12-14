;; Shared portable module (greet/main.cljc) compiled to both JVM and JavaScript:
;; JVM: clojure -M -m greet.main
;; JS:  clojure -M -m cljs.main -t node -c greet.main
(ns greet.main)

(defn greet [person-name]
  (str "Hello, " person-name "!"))

(defn -main [& _arguments]
  (println (greet "Ada")))
