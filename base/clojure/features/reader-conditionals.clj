;; Inside a .cljc file, #?(:clj "jvm" :cljs "js" :default "other") is read directly.
(def source "#?(:clj \"jvm\" :cljs \"js\" :default \"other\")")

(defn read-for-platform [feature]
  (read-string {:read-cond :allow :features #{feature}} source))

(println (read-for-platform :clj))  ; => jvm
(println (read-for-platform :cljs)) ; => js
(println (read-for-platform :bb))   ; => other
