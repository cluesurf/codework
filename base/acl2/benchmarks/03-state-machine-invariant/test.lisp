(in-package "ACL2")

(ld "code.lisp")

(defconst *trace*
  '(request-one enter-one request-two leave-one enter-two))

(assert-event
  (equal (run-trace (initial-state) *trace*)
         (make-protocol-state 'idle 'critical 'second)))

(assert-event
  (mutual-exclusion-p (run-trace (initial-state) *trace*)))

(assert-event
  (safety-invariant-p (run-trace (initial-state) *trace*)))
