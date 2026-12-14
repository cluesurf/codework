(in-package "ACL2")

(defun make-protocol-state (process-one process-two lock-owner)
  (list process-one process-two lock-owner))

(defun state-process-one (s) (car s))
(defun state-process-two (s) (cadr s))
(defun state-lock-owner (s) (caddr s))

(defun initial-state ()
  (make-protocol-state 'idle 'idle 'nobody))

(defun safety-invariant-p (s)
  (and (implies (equal (state-process-one s) 'critical)
                (equal (state-lock-owner s) 'first))
       (implies (equal (state-process-two s) 'critical)
                (equal (state-lock-owner s) 'second))))

(defun mutual-exclusion-p (s)
  (not (and (equal (state-process-one s) 'critical)
            (equal (state-process-two s) 'critical))))

(defun step-action (s action)
  (let ((p1 (state-process-one s))
        (p2 (state-process-two s))
        (owner (state-lock-owner s)))
    (cond ((and (equal action 'request-one) (equal p1 'idle))
           (make-protocol-state 'waiting p2 owner))
          ((and (equal action 'enter-one) (equal p1 'waiting) (equal owner 'nobody))
           (make-protocol-state 'critical p2 'first))
          ((and (equal action 'leave-one) (equal p1 'critical) (equal owner 'first))
           (make-protocol-state 'idle p2 'nobody))
          ((and (equal action 'request-two) (equal p2 'idle))
           (make-protocol-state p1 'waiting owner))
          ((and (equal action 'enter-two) (equal p2 'waiting) (equal owner 'nobody))
           (make-protocol-state p1 'critical 'second))
          ((and (equal action 'leave-two) (equal p2 'critical) (equal owner 'second))
           (make-protocol-state p1 'idle 'nobody))
          (t s))))

(defun run-trace (s actions)
  (if (atom actions)
      s
      (run-trace (step-action s (car actions)) (cdr actions))))

(defthm invariant-implies-mutex
  (implies (safety-invariant-p s)
           (mutual-exclusion-p s)))

(defthm initial-invariant
  (safety-invariant-p (initial-state)))

(defthm step-preserves-invariant
  (implies (safety-invariant-p s)
           (safety-invariant-p (step-action s action))))

(defthm trace-preserves-invariant
  (implies (safety-invariant-p s)
           (safety-invariant-p (run-trace s actions)))
  :hints (("Goal"
           :induct (run-trace s actions)
           :in-theory (disable safety-invariant-p step-action))))

(defthm reachable-mutual-exclusion
  (mutual-exclusion-p (run-trace (initial-state) actions))
  :hints (("Goal"
           :in-theory (disable safety-invariant-p
                               mutual-exclusion-p
                               initial-state
                               run-trace)
           :use ((:instance initial-invariant)
                 (:instance trace-preserves-invariant
                            (s (initial-state)))
                 (:instance invariant-implies-mutex
                            (s (run-trace (initial-state) actions)))))))
