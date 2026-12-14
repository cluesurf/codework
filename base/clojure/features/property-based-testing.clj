;; Dependency: org.clojure/test.check
(ns prop-demo
  (:require [clojure.test.check :as tc]
            [clojure.test.check.generators :as gen]
            [clojure.test.check.properties :as prop]))

(def reverse-involutive
  (prop/for-all [xs (gen/vector gen/small-integer)]
    (= (vec (reverse (reverse xs))) xs)))

(def result (tc/quick-check 100 reverse-involutive))

(println (select-keys result [:pass? :num-tests]))
;; => {:pass? true, :num-tests 100}
