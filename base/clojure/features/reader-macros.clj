(ns reader-macro-demo
  (:require [clojure.edn :as edn]
            [clojure.string :as str]))

(defn parse-int-vector [text]
  (mapv #(Long/parseLong %) (str/split (str/trim text) #"\s+")))

(def values
  (edn/read-string {:readers {'ints parse-int-vector}}
                   "#ints \"10 20 30\""))

(println values)         ; => [10 20 30]
(println (nth values 1)) ; => 20
