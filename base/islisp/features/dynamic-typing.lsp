(let ((slot 10))
  (format (standard-output) "sum: ~D~%" (+ slot 5))
  (setq slot "ten")
  (format (standard-output) "len: ~D~%" (length slot)))
