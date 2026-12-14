(defn parse-or-default [text fallback]
  (try
    (let [parsed (scan-number text)]
      (if (nil? parsed)
        (error "invalid integer")
        parsed))
    ([_] fallback)))

(print (parse-or-default "42" 0))  # 42
(print (parse-or-default "bad" 0)) # 0
