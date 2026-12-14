;; Dependency: org.clojure/core.async
(ns select-demo
  (:require [clojure.core.async :refer [chan >!! alts!!]]))

(defn select-ready-channel []
  (let [channel-a (chan 1)
        channel-b (chan 1)]
    (>!! channel-a "readyA")
    (let [[value _selected] (alts!! [channel-a channel-b])]
      value)))

(println (select-ready-channel)) ; => readyA
