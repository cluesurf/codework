(defn parse-positive [text]
  (def parsed (scan-number text))
  (when (or (nil? parsed) (<= parsed 0))
    (error "value must be positive"))
  parsed)

(defn safe-positive [text]
  (try
    (parse-positive text)
    ([_] 0)))

(print (safe-positive "12")) # 12
(print (safe-positive "-4")) # 0
