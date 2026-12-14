(defn emit-steps []
  (yield "step-1")
  (yield "step-2"))

(def worker
  (coro
    (emit-steps)
    "done"))

(print (resume worker)) # step-1
(print (resume worker)) # step-2
(print (resume worker)) # done
