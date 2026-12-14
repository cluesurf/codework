(ns app.math
  (:require [cljs.test :refer [deftest is run-tests]]))

(defn add [a b]
  (+ a b))

(deftest add-sums-two-integers
  (is (= (add 2 3) 5)))

(run-tests)
