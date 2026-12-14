(defn running-total [start]
  (coro
    (var total start)
    (while true
      (def delta (yield total))
      (+= total delta))))

(def worker (running-total 10))
(def yields [(resume worker) (resume worker 5) (resume worker 3)])

(pp yields) # (10 15 18)
