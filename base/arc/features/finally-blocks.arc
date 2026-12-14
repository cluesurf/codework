(= events nil)

(def record (entry)
  (= events (join events (list entry))))

(def run-with-cleanup (should-fail)
  (protect
    (fn ()
      (record "open")
      (when should-fail (err "failure")))
    (fn ()
      (record "closed"))))

(on-err (fn (ex) nil) (fn () (run-with-cleanup t)))
(prn events)
