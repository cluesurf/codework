;; Backslash escapes embedded double quotes while newlines appear directly.
(let ((greeting "Hello, \"world\"
"))
  (format t "~A" greeting)
  (format t "length: ~A~%" (length greeting))
  (format t "ends with newline: ~A~%"
          (char= (char greeting (1- (length greeting))) #\Newline)))
