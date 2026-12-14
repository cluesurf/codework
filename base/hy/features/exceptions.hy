(defn parse-positive [text]
  (setv value (int text))
  (when (<= value 0)
    (raise (ValueError "value must be positive")))
  value)

(defn safe-positive [text]
  (try
    (parse-positive text)
    (except [ValueError]
      0)))

(print (safe-positive "12")) ; => 12
(print (safe-positive "-4")) ; => 0
