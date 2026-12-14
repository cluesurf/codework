;; &OPTIONAL parameters supply default values whenever callers omit them.
(defun greet (name &optional (punctuation "!"))
  (format nil "Hello, ~A~A" name punctuation))

(format t "~S~%" (greet "Ada"))
(format t "~S~%" (greet "Ada" "?"))
