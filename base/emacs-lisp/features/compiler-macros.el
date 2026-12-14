;;; -*- lexical-binding: t; -*-

(eval-and-compile
  (defun square--compiler-macro (form x)
    (if (numberp x)
        (* x x)
      form)))

(defun square (x)
  (declare (compiler-macro square--compiler-macro))
  (* x x))

(let ((runtime-five 5)
      (expander (get 'square 'compiler-macro)))
  (princ (format "constant expand: %S\n"
                 (funcall expander '(square 6) 6)))
  (princ (format "variable expand: %S\n"
                 (funcall expander '(square runtime-five) 'runtime-five)))
  (princ (format "runtime call: %d\n" (square runtime-five))))
