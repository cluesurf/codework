(defn parse-or-default [text fallback]
  (try
    (Long/parseLong text)
    (catch NumberFormatException _
      fallback)))

(println (parse-or-default "42" 0))  ; => 42
(println (parse-or-default "bad" 0)) ; => 0
