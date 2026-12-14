; Runtime values carry dynamic type tags across rebinding
(let* ((slot 10)
       (sum (+ slot 5)))
  (let* ((slot "ten")
         (len (string-length slot)))
    (run* (q)
      (== q (list sum len)))))
; => ((15 3))
