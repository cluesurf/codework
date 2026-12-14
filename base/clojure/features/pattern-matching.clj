;; Dependency: org.clojure/core.match
(ns score-match
  (:require [clojure.core.match :refer [match]]))

(defn classify-score [score]
  (match [score]
    [100] "perfect"
    [(_ :guard #(<= 80 % 99))] "strong"
    [(_ :guard #(<= 60 % 79))] "passing"
    :else "retry"))

(println (classify-score 100)) ; => perfect
(println (classify-score 88))  ; => strong
(println (classify-score 65))  ; => passing
(println (classify-score 42))  ; => retry
