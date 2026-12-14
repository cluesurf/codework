(defn parse-positive [text]
  (let [value (Long/parseLong text)]
    (if (pos? value)
      value
      (throw (ex-info "Expected a positive integer" {:input text})))))

(defn safe-positive [text]
  (try
    (parse-positive text)
    (catch Exception _
      0)))

(println (safe-positive "12")) ; => 12
(println (safe-positive "-4")) ; => 0
