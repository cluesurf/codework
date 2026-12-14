(defn build-orphan-cycle []
  (let [orphan-a #js {:name "a"}
        orphan-b #js {:name "b"}]
    (set! (.-peer orphan-a) orphan-b)
    (set! (.-peer orphan-b) orphan-a)
    nil))

(let [tail {:name "tail"}
      middle {:name "middle" :next tail}
      head {:name "head" :next middle}]
  (build-orphan-cycle) ; Unreachable cycle is reclaimed by the JS tracing GC
  (assert (= (get-in head [:next :next :name]) "tail")))
