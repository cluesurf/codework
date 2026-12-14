;; Compiling a function with an unread local variable signals a compiler warning.
(handler-bind ((warning (lambda (w)
                          (format t "diagnostic: ~A~%" w)
                          (muffle-warning w))))
  (compile 'compute-area-warn
           '(lambda (width height)
              (let ((extra (+ width height)))
                (* width height)))))

;; Explicitly declaring (ignore extra) compiles cleanly without warnings.
(defun compute-area (width height)
  (let ((extra (+ width height)))
    (declare (ignore extra))
    (* width height)))

(format t "area: ~A~%" (compute-area 6 7))
