(defn sum-spawned-products []
  (def mailbox (ev/chan 2))
  (ev/spawn
    (ev/give mailbox (* 6 7)))
  (ev/spawn
    (ev/give mailbox (* 3 5)))
  (+ (ev/take mailbox) (ev/take mailbox)))

(print (sum-spawned-products)) # 57
