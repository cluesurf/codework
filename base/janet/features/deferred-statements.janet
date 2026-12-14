(defn run-with-trace []
  (def trace @[])
  (do
    (array/push trace "open")
    (defer (array/push trace "close")
      (array/push trace "work")))
  trace)

(pp (run-with-trace)) # @["open" "work" "close"]
