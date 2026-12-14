(defn run-with-cleanup [should-fail log]
  (array/push log "open")
  (defer (array/push log "closed")
    (when should-fail
      (error "operation failed"))))

(def normal-log @[])
(run-with-cleanup false normal-log)
(pp normal-log) # @["open" "closed"]

(def failed-log @[])
(try
  (run-with-cleanup true failed-log)
  ([_] nil))
(pp failed-log) # @["open" "closed"]
