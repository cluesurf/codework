\version "2.24.0"

#(let ((left 'ready)
       (right 'ready)
       (other 'paused))
  (ly:message "same=~a diff=~a"
    (eq? left right)
    (eq? left other)))
