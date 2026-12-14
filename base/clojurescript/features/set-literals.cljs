(let [base-tags #{"red" "blue"}
      tags (into base-tags ["red" "green"])]
  (assert (= (count tags) 3))
  (assert (contains? tags "green")))
