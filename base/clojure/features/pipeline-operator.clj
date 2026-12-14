(ns pipeline-demo
  (:require [clojure.string :as str]))

(defn normalize-name [raw]
  (->> raw
       str/trim
       (re-seq #"\S+")
       (map str/capitalize)
       (str/join " ")))

(println (normalize-name " ada lovelace ")) ; => Ada Lovelace
