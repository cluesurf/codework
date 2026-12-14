(ns multiline-demo
  (:require [clojure.string :as str]))

(def address "Line 1
Line 2")

(def lines (str/split-lines address))

(println (count lines)) ; => 2
(println lines)         ; => [Line 1 Line 2]
