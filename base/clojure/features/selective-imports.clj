(ns stats
  (:refer-clojure :exclude [min max abs]))

(defn min [a b] (if (< a b) a b))
(defn max [a b] (if (> a b) a b))
(defn abs [x] (if (neg? x) (- x) x))

(ns demo
  (:refer-clojure :exclude [min max abs]))

;; In separate files: (:require [stats :refer [min max]])
(refer 'stats :only '[min max])

(println (min 3 7)) ; => 3
(println (max 3 7)) ; => 7
;; (abs -3) fails to resolve because `abs` was not imported.
