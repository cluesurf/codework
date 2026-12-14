(defn even-squares [limit]
  (seq [value :range-to [1 limit]
        :when (even? value)]
    (* value value)))

(pp (even-squares 10)) # @[4 16 36 64 100]
