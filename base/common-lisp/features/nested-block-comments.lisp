(defun active-value ()
  #| Outer block comment disabling old logic:
     #| Inner block comment around a disabled expression:
        (+ 1 2 3)
     |#
     (error "never compiled")
  |#
  42)

(format t "~A~%" (active-value))
