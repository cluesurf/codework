(defn fetch-greeting [name]
  (ev/sleep 0)
  (string "Hello, " name "!"))

(def [greeting]
  (ev/gather
    (fetch-greeting "Ada")))

(print greeting) # Hello, Ada!
