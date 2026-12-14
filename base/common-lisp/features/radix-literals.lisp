;; Built-in #b, #o, and #x reader prefixes parse binary, octal, and hex integers.
(let ((binary-val #b101010)
      (octal-val  #o52)
      (hex-val    #x2A))
  (format t "~A ~A ~A~%" binary-val octal-val hex-val)
  (format t "all equal: ~A~%" (= binary-val octal-val hex-val 42)))
