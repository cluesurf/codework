(defn unique-tag-count []
  ;; Clojure set literals reject duplicate keys at read time.
  (let [tags (conj #{"red" "blue" "green"} "red")]
    (count tags)))

(println (unique-tag-count)) ; => 3
