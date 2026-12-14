(let ((slot 10))
  (let ((sum (+ slot 5)))
    (setf slot "ten")
    (list sum (length slot))))
