(ns gc-demo
  (:import [java.lang.ref WeakReference]))

(def head {:value "head"
           :next {:value "middle"
                  :next {:value "tail"}}})

(let [[ref-a ref-b]
      (let [orphan-a (atom {:value "a" :next nil})
            orphan-b (atom {:value "b" :next orphan-a})]
        (swap! orphan-a assoc :next orphan-b)
        [(WeakReference. orphan-a) (WeakReference. orphan-b)])]
  (System/gc)
  (println (get-in head [:next :next :value])) ; => tail
  (println [(.get ref-a) (.get ref-b)]))       ; => [nil nil]
