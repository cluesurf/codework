(defn run-with-cleanup [should-fail log]
  (try
    (swap! log conj "open")
    (when should-fail
      (throw (js/Error. "failure")))
    (finally
      (swap! log conj "closed"))))

(let [ok-log (atom [])
      err-log (atom [])]
  (run-with-cleanup false ok-log)
  (try (run-with-cleanup true err-log) (catch :default _ nil))
  (assert (= @ok-log ["open" "closed"]))
  (assert (= @err-log ["open" "closed"])))
