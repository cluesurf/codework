(ns doc-demo
  (:refer-clojure :exclude [double]))

(defn double
  "Returns twice the numeric value `n`.
   Parameter `n` is a number and the return value is `(* 2 n)`."
  [n]
  (* 2 n))

(println (double 6))
(println (:doc (meta #'double)))
