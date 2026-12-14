(defn read-at [numbers index]
  (numbers index))

(def values @[10 20 30])
(print (read-at values 2)) # 30

(def bounds-error
  (try
    (read-at values 5)
    ([error-message] error-message)))

(print bounds-error) # expected integer key for array in range [0, 3), got 5
