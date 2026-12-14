(let ((total 10))
  (let ((inner-total (let ((total 25))
                       total)))
    (list inner-total total)))
