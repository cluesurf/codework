(let ((greeting (string-append "Hello, \"world\"" (create-string 1 #\newline))))
  (format (standard-output) "Length: ~D, ends with LF: ~A~%"
          (length greeting)
          (char= (elt greeting (- (length greeting) 1)) #\newline))
  (format (standard-output) "~A" greeting))
