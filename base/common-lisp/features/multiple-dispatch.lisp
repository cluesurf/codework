(defclass asteroid () ())
(defclass ship () ())

(defgeneric collide (a b))

(defmethod collide ((a ship) (b asteroid)) "shield hit")
(defmethod collide ((a asteroid) (b ship)) "shield hit")
(defmethod collide ((a asteroid) (b asteroid)) "bounce")
(defmethod collide ((a ship) (b ship)) "docking alert")

(let ((s (make-instance 'ship))
      (a (make-instance 'asteroid)))
  (format t "~S~%" (collide s a))
  (format t "~S~%" (collide a a)))
