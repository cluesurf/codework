(ns app.channels
  (:require [cljs.core.async :refer [chan go >! <!]]))

(let [ch (chan)]
  (go (>! ch 21))
  (go
    (let [received (<! ch)
          doubled (* received 2)]
      (assert (= doubled 42))
      (js/console.log doubled))))
