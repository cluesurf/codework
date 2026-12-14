(defn send-and-drain-buffered []
  (def channel (ev/chan 2))
  (ev/give channel 10)
  (ev/give channel 20)
  [(ev/take channel) (ev/take channel)])

(pp (send-and-drain-buffered)) # (10 20)
