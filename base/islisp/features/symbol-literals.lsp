(let ((left 'ready)
      (right 'ready)
      (other 'paused))
  (format (standard-output) "same: ~A, different: ~A~%"
          (eq left right)
          (eq left other)))
