(in-package "ACL2")

;; Non-executable ghost history participates in logical proofs via MBE,
;; while :exec erases history updates completely from compiled code.
(defun-nx record-ghost-history (x history)
  (append history (list x)))

(defun push-stack (x stack history)
  (declare (xargs :guard (true-listp stack)))
  (mbe :logic (mv (cons x stack) (record-ghost-history x history))
       :exec (mv (cons x stack) nil)))

(defthm push-top-matches-last-ghost-history
  (mv-let (next-stack next-history)
          (push-stack x stack history)
          (equal (car next-stack)
                 (car (last next-history)))))
