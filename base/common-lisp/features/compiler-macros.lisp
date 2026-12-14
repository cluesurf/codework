(defun square (x)
  (* x x))

(define-compiler-macro square (&whole form x)
  (if (constantp x)
      (* x x)
      form))

(let ((runtime-five 5))
  (format t "constant expand: ~A~%"
          (funcall (compiler-macro-function 'square) '(square 6) nil))
  (format t "variable expand: ~A~%"
          (funcall (compiler-macro-function 'square) '(square runtime-five) nil))
  (format t "runtime call:    ~A~%" (square runtime-five)))
