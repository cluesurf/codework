(defn run-with-cleanup [should-fail log]
  (try
    (swap! log conj "open")
    (when should-fail
      (throw (ex-info "Operation failed" {})))
    (finally
      (swap! log conj "closed"))))

(let [ok-log (atom [])
      error-log (atom [])]
  (run-with-cleanup false ok-log)
  (try
    (run-with-cleanup true error-log)
    (catch Exception _))
  (println @ok-log)    ; => [open closed]
  (println @error-log)) ; => [open closed]
