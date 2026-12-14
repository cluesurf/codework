(fn emit-steps []
  (coroutine.yield "step-1")
  (coroutine.yield "step-2"))

(local worker
  (coroutine.create
    (fn []
      (emit-steps)
      "done")))

(for [_ 1 3]
  (local (ok value) (coroutine.resume worker))
  (assert ok)
  (print value))
