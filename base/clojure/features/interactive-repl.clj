;; Interactive session: clj
;; user=> (def x 21)
;; #'user/x
;; user=> (* x 2)
;; 42
(ns repl-demo
  (:require [clojure.main :as main]))

(with-in-str "(def x 21)\n(* x 2)\n"
  (main/repl :prompt (fn [])))
