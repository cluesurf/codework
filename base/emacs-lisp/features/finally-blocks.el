;;; -*- lexical-binding: t; -*-

(defun run-with-cleanup (should-fail log-box)
  (unwind-protect
      (progn
        (setcar log-box (append (car log-box) '("open")))
        (when should-fail
          (error "Operation failed")))
    (setcar log-box (append (car log-box) '("closed")))))

(let ((normal-log (list nil))
      (error-log (list nil)))
  (run-with-cleanup nil normal-log)
  (condition-case nil
      (run-with-cleanup t error-log)
    (error nil))
  (princ (format "normal=%S error=%S\n" (car normal-log) (car error-log))))
