(in-package "ACL2")

;; ACL2 values carry runtime type tags rather than fixed variable types.
(defun dynamic-sequence ()
  (let* ((slot 10)
         (sum (+ slot 5))
         (slot "ten")
         (size (length slot)))
    (list sum size)))

(defthm dynamic-sequence-sample
  (equal (dynamic-sequence) '(15 3)))
