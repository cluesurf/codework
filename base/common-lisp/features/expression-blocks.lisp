;; LET forms a lexical expression block whose final form is its value.
(let ((area (let ((width 6)
                  (height 7))
              (* width height))))
  (format t "area: ~A~%" area)
  (format t "width bound outside: ~A~%" (boundp 'width)))
