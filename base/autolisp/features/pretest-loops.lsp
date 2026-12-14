(defun halvings (n / steps)
  (setq steps 0)
  (while (> n 1)
    (setq n (/ n 2)
          steps (1+ steps))
  )
  steps
)

(princ (list (halvings 1) (halvings 16))) ; (0 4)
