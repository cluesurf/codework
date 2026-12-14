(set-logic QF_SLIA)
(define-const finalValue Int
  (let ((value "42"))
    (let ((value (str.to_int value)))
      (let ((value (* value 2)))
        value))))
(assert (= finalValue 84))
(check-sat)
(get-value (finalValue))
