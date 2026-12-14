(def nickname nil)

(defn display-name [name]
  (if (nil? name)
    "guest"
    name))

(assert (= (display-name nickname) "guest"))
(assert (= (display-name "") ""))
(assert (= (display-name 0) 0))
