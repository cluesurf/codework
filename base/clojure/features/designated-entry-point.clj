;; Run with: clojure -M -m app.main
(ns app.main
  (:gen-class))

(defn -main [& _arguments]
  (println "ready")
  (System/exit 0))
