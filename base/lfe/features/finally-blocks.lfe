(defmodule finally-blocks
  (export (run-with-cleanup 2) (demo 1)))

(defun run-with-cleanup (should-fail log-pid)
  (try
    (progn
      (! log-pid "open")
      (if should-fail
        (erlang:error 'operation-failed)
        'ok))
    (after
      (! log-pid "closed"))))

(defun demo (should-fail)
  (let* ((outcome (try
                    (run-with-cleanup should-fail (self))
                    (catch
                      ((tuple 'error reason _) (tuple 'error reason)))))
         (first (receive (msg1 msg1)))
         (second (receive (msg2 msg2))))
    (tuple outcome (list first second))))
