(defun dynamic-slot (/ slot sum-val len-val)
  (setq slot 10)
  (setq sum-val (+ slot 5))
  (setq slot "ten")
  (setq len-val (strlen slot))
  (list sum-val len-val)
)

(princ (dynamic-slot)) ; (15 3)
