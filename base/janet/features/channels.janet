(defn channel-round-trip [value]
  (def channel (ev/chan 1))
  (ev/spawn
    (ev/give channel value))
  (* 2 (ev/take channel)))

(print (channel-round-trip 21)) # 42
