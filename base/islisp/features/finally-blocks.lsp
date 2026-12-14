(defglobal event-log nil)

(defun run-with-cleanup (should-fail)
  (unwind-protect
      (progn
        (setq event-log (append event-log (list "open")))
        (if should-fail
            (error "operation failed")))
    (setq event-log (append event-log (list "closed")))))

(block done
  (with-handler (lambda (c) (return-from done nil))
    (run-with-cleanup t)))
(format (standard-output) "~S~%" event-log)
