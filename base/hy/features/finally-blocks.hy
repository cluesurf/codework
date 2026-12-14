(defn run-with-cleanup [should-fail log]
  (try
    (.append log "open")
    (when should-fail
      (raise (RuntimeError "operation failed")))
    (finally
      (.append log "closed"))))

(setv normal-log [])
(run-with-cleanup False normal-log)
(print normal-log) ; => ['open', 'closed']

(setv failed-log [])
(try
  (run-with-cleanup True failed-log)
  (except [RuntimeError]
    (print failed-log))) ; => ['open', 'closed']
