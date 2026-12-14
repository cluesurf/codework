\version "2.24.0"

#(let ((slot 10))
  (ly:message "int=~a" (+ slot 5))
  (set! slot "ten")
  (ly:message "len=~a" (string-length slot)))
