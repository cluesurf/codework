;; Dependency: org.clojure/core.async
(ns channel-demo
  (:require [clojure.core.async :refer [chan go >! <!! close!]]))

(defn channel-round-trip [value]
  (let [channel (chan 1)]
    (go
      (>! channel value)
      (close! channel))
    (* 2 (<!! channel))))

(println (channel-round-trip 21)) ; => 42
