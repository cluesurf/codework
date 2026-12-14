(in-package "ACL2")

(defconst *session-counter* 42)

;; Save the live ACL2 session image to disk as a resumable executable:
;;   (save-exec "snap" "Session image preserving *session-counter* = 42")
;; Launching ./snap restores the heap so *session-counter* immediately reads 42.
(defun inspect-session-counter ()
  *session-counter*)

(defthm session-counter-preserved
  (equal (inspect-session-counter) 42))
