(def key-val-grammar
  (peg/compile
    ~{:key (<- (some (+ :w "_" "-")))
      :value (<- (some (+ :w "_" "-" ".")))
      :pair (/ (* :key "=" :value)
               ,(fn [key value] {:key key :value value}))
      :main (* :pair -1)}))

(defn parse-key-val [text]
  (when-let [matched (peg/match key-val-grammar text)]
    (first matched)))

(pp (parse-key-val "host=localhost")) # {:key "host" :value "localhost"}
(pp (parse-key-val "=missing"))       # nil
