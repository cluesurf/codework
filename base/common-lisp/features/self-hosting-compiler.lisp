;; SBCL is a self-hosting Common Lisp compiler written in Common Lisp.
;; Stage-1 -> Stage-2 -> Stage-3 fixpoint bootstrap:
;;   sh make.sh --xc-host="sbcl --disable-debugger"   # builds stage-2
;;   sh make.sh --xc-host="./src/runtime/sbcl"        # builds stage-3
(defun compile-stage (source-form)
  (compile nil `(lambda () ,source-form)))

(let* ((stage-2 (compile-stage '(format nil "Hello, ~A!" "Ada")))
       (stage-3 (compile-stage '(format nil "Hello, ~A!" "Ada"))))
  (format t "identical output: ~A~%"
          (string= (funcall stage-2) (funcall stage-3))))
