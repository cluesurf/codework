(defdynamic *scale* 2)

(defun scaled (value)
  (* value (dynamic *scale*)))

(defun with-scale-ten (value)
  (dynamic-let ((*scale* 10))
    (scaled value)))

(format (standard-output) "~D ~D~%" (with-scale-ten 4) (scaled 4))
