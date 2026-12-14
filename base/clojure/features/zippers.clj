(ns zipper-demo
  (:require [clojure.zip :as z]))

(def tree [1 [2 3] 4])

(def focus-location
  (-> (z/vector-zip tree)
      z/down
      z/right
      z/down))

(def updated-tree
  (-> focus-location
      (z/replace 20)
      z/root))

(println (z/node focus-location)) ; => 2
(println updated-tree)            ; => [1 [20 3] 4]
(println tree)                    ; => [1 [2 3] 4]
