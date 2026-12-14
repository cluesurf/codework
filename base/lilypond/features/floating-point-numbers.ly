\version "2.24.0"

#(define (circle-area radius)
  (* 3.141592653589793 radius radius))

#(let ((inf (/ 1.0 0.0))
       (nan (/ 0.0 0.0)))
  (ly:message "area=~a inf=~a nan-neq=~a"
    (circle-area 2.5) inf (not (= nan nan))))
