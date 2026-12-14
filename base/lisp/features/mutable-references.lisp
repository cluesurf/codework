(defstruct (ref (:constructor ref (value)))
  value)

(defun add-five (cell)
  (incf (ref-value cell) 5))

(let ((total (ref 10)))
  (add-five total)
  (ref-value total))
