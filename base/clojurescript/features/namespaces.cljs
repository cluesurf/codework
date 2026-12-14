(ns app.csv
  (:require [clojure.string :as str]))
(defn format [items] (str/join "," items))

(ns app.tsv
  (:require [clojure.string :as str]))
(defn format [items] (str/join "\t" items))

(ns app.main
  (:require [app.csv :as csv]
            [app.tsv :as tsv]))

(assert (= (csv/format ["a" "b"]) "a,b"))
(assert (= (tsv/format ["a" "b"]) "a\tb"))
