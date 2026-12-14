(ns app.reader
  (:require [cljs.reader :as reader]))

(reader/register-tag-parser! 'vec-list (fn [items] (vec items)))

(let [parsed (reader/read-string "#vec-list [10 20 30]")]
  (assert (= (nth parsed 1) 20)))
