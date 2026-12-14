(def semver-pattern #"^\d+\.\d+\.\d+$")

(defn matches? [text]
  (boolean (re-matches semver-pattern text)))

(println (matches? "1.4.2")) ; => true
(println (matches? "v1.4"))  ; => false
