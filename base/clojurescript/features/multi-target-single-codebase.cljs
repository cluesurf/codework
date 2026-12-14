;; Shared .cljc source compiling to both JVM Clojure and JS ClojureScript
(ns shared.greeter)

(defn greet [name]
  (str "Hello, " name "!"))

(defn runtime-name []
  #?(:clj "JVM" :cljs "JavaScript"))

(assert (= (greet "Ada") "Hello, Ada!"))
