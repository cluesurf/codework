;; Reader conditionals discard inactive branches before evaluation or compilation.
(defun read-platform (features)
  (let ((*features* features))
    (read-from-string "(or #+clj \"jvm\" #+cljs \"js\" \"other\")")))

(format t ":clj  -> ~S~%" (eval (read-platform '(:clj))))
(format t ":cljs -> ~S~%" (eval (read-platform '(:cljs))))
(format t "other -> ~S~%" (eval (read-platform '())))
