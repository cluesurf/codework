(defun halvings (n)
  (let ((steps 0))
    (loop while (> n 1) do
      (setf n (floor n 2))
      (incf steps))
    steps))

(format t "~A~%" (halvings 16))
(format t "~A~%" (halvings 1))
