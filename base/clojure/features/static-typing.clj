;; Dependency: org.typedclojure/typed.clj.checker
(ns billing
  (:require [typed.clojure :as t]))

(t/ann line-total [t/Int t/Int :-> t/Int])
(defn line-total [unit-price quantity]
  (* unit-price quantity))

;; Verify statically with `(t/check-ns 'billing)`
(println (line-total 15 3)) ; => 45
