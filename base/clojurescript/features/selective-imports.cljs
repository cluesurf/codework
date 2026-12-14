(ns app.main
  (:refer-clojure :exclude [min max])
  (:require [stats :refer [min max]]))

(def low (min 3 7))
(def high (max 3 7))
;; Referencing `abs` here fails to resolve because only `min` and `max` were imported.
(assert (= [low high] [3 7]))
