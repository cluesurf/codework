;; Quoted symbols intern to one unique object for constant-time EQ identity checks.
(let ((left 'ready)
      (right 'ready)
      (other 'paused))
  (format t "left eq right: ~A~%" (eq left right))
  (format t "left eq other: ~A~%" (eq left other))
  (format t "symbol name:   ~S~%" (symbol-name left)))
