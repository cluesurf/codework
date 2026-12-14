;; Transpile to readable JavaScript via `clj -M -m cljs.main -c app.greet`
(ns app.greet)

(defn ^string greet [^string name]
  (str "Hello, " name "!"))

(js/console.log (greet "Ada"))
