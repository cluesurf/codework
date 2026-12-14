(let ((value "42"))
  (let ((value (parse-integer value)))
    (let ((value (* value 2)))
      value)))
