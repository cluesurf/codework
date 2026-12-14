(ns csv
  (:refer-clojure :exclude [format])
  (:require [clojure.string :as str]))

(defn format [items]
  (str/join "," items))

(ns tsv
  (:refer-clojure :exclude [format])
  (:require [clojure.string :as str]))

(defn format [items]
  (str/join "\t" items))

(ns demo)

(println (csv/format ["a" "b"])) ; => a,b
(println (tsv/format ["a" "b"])) ; => a\tb
