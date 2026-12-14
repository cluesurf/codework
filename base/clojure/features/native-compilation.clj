;; Compile to a standalone native binary with GraalVM native-image:
;; clojure -M -e "(compile 'hello.native)"
;; native-image --no-fallback -H:Name=hello -cp target/hello.jar hello.native
;; ./hello => Hello, Ada!
(ns hello.native
  (:gen-class))

(set! *warn-on-reflection* true)

(defn -main [& _arguments]
  (println "Hello, Ada!"))
