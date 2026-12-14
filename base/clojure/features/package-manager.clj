;; deps.edn:
;; {:paths ["src"]
;;  :deps {org.clojure/clojure {:mvn/version "1.12.0"}}
;;  :aliases {:run {:main-opts ["-m" "hello-demo.main"]}}}
;;
;; Build and run: clojure -M:run
(ns hello-demo.main)

(defn -main [& _arguments]
  (println "hello-demo"))
