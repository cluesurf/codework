(defn run-two-step-fiber []
  (def worker
    (fiber/new
      (fn []
        (yield "step1")
        (yield "step2"))
      :y))
  [(resume worker) (resume worker)])

(pp (run-two-step-fiber)) # ("step1" "step2")
