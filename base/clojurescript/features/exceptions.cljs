(defn parse-positive [text]
  (let [n (js/parseInt text 10)]
    (if (or (js/isNaN n) (<= n 0))
      (throw (ex-info "Expected positive integer" {:input text}))
      n)))

(defn parse-or-zero [text]
  (try
    (parse-positive text)
    (catch :default _ 0)))

(assert (= (parse-or-zero "-4") 0))
(assert (= (parse-or-zero "12") 12))
