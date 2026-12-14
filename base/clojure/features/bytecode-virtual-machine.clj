;; Compile to portable JVM .class bytecode: clojure -M -e "(compile 'hello.main)"
;; Execute on the JVM: java -cp classes:clojure.jar hello.main
(ns hello.main
  (:gen-class))

(defn -main [& _arguments]
  (println "Hello, Ada!"))
