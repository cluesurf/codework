;; Save a live Lisp heap image preserving *session-counter* = 42.
;; Relaunching from the saved image prints 42 immediately:
;;   ./snap.image
(defparameter *session-counter* 42)

(defun resume-entry ()
  (format t "session-counter: ~A~%" *session-counter*))

(defun save-snapshot (path)
  #+sbcl  (sb-ext:save-lisp-and-die path :toplevel #'resume-entry :executable t)
  #+clisp (ext:saveinitmem path :init-function #'resume-entry :quiet t :executable t)
  #+ccl   (ccl:save-application path :toplevel-function #'resume-entry))

(format t "ready to snapshot counter=~A~%" *session-counter*)
