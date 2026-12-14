# Workaround: emulate multi-shot delimited continuations with Janet fibers
# (`fiber/new`, `yield`, `resume`) and cloning suspended frames via `make-image`.
(defn reset [thunk]
  (def worker (fiber/new thunk :y))
  (def yielded (resume worker))
  (if (= (fiber/status worker) :pending)
    (let [snapshot (make-image worker)
          continue (fn [value] (resume (load-image snapshot) value))]
      (yielded continue))
    yielded))

(defn shift [handler]
  (yield handler))

(def result
  (reset
    (fn []
      (+ 10 (shift (fn [continue]
                     (+ (continue 3) (continue 5))))))))

(print result) # 28
