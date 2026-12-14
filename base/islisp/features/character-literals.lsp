(let ((letter #\A)
      (omega #\Ω))
  (format (standard-output) "~A -> ~D~%" letter (convert letter <integer>))
  (format (standard-output) "~A -> ~D~%" omega (convert omega <integer>)))
