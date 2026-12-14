(defn unique-tag-count []
  (setv tags #{"red" "blue" "red" "green"})
  (len tags))

(print (unique-tag-count)) ; => 3
