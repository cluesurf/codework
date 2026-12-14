\version "2.24.0"

#(let ((is-ready #t)
       (has-error #f))
  (ly:message "ok=~a bad=~a int-is-bool=~a"
    (and is-ready (not has-error))
    (or (not is-ready) has-error)
    (boolean? 1)))
