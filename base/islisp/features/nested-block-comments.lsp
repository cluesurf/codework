(defun active-value ()
  #| outer disabled block
     #| inner disabled expression: (+ 10 20) |#
     still inside outer block comment |#
  42)

(format (standard-output) "~D~%" (active-value))
