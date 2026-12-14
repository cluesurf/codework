(def nickname nil)

(defn display-name [value]
  (if (nil? value)
    "guest"
    value))

(println (display-name nickname)) ; => guest
(println (display-name "Ada"))    ; => Ada
(println (display-name ""))       ; => ""
