(def platform
  #?(:clj "jvm"
     :cljs "js"
     :default "other"))

(assert (= platform "js"))
(js/console.log platform)
