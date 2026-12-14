(deftype user-id () '(or integer string))

(defun format-id (id)
  (check-type id user-id)
  (etypecase id
    (integer (format nil "#~D" id))
    (string  (format nil "@~A" id))))

(format t "~S~%" (format-id 42))
(format t "~S~%" (format-id "ada"))
