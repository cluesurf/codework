\version "2.24.0"

#(define head (list 'head 'middle 'tail))

#(let ((orphan-a (cons 'a #f))
       (orphan-b (cons 'b #f)))
  (set-cdr! orphan-a orphan-b)
  (set-cdr! orphan-b orphan-a))

#(gc)
#(ly:message "surviving=~a" head)
