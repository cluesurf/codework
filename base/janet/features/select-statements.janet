(defn select-ready-channel []
  (def channel-a (ev/chan 1))
  (def channel-b (ev/chan 1))
  (ev/give channel-a "readyA")
  (match (ev/select channel-a channel-b)
    [:take _ message] message
    [:close _] nil))

(print (select-ready-channel)) # readyA
