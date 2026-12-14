(in-package "ACL2")

;; Ordinary bindings in ACL2 are immutable; controlled in-place state
;; requires an explicit single-threaded object (stobj).
(defstobj counter
  (count-value :type integer :initially 0))

(defun bump-counter (counter)
  (declare (xargs :stobjs counter))
  (let* ((counter (update-count-value (+ (count-value counter) 1) counter))
         (counter (update-count-value (+ (count-value counter) 1) counter)))
    (mv (count-value counter) counter)))

(defun immutable-derivation ()
  (let* ((base 10)
         (next (+ base 5)))
    (list base next)))

(defthm immutable-derivation-check
  (equal (immutable-derivation) '(10 15)))
