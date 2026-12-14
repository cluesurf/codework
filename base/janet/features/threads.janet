# Janet spawns OS threads with isolated VMs via `ev/spawn-thread` and exchanges
# values across thread boundaries using `ev/thread-chan`.
(defn threaded-sum [left right]
  (def results (ev/thread-chan 2))
  (ev/spawn-thread
    (ev/give results (sum left)))
  (ev/spawn-thread
    (ev/give results (sum right)))
  (+ (ev/take results) (ev/take results)))

(print (threaded-sum [1 2 3] [4 5 6])) # 21
