(defclass <asteroid> () ())
(defclass <ship> () ())

(defgeneric collide (a b))
(defmethod collide ((a <asteroid>) (b <asteroid>)) "rock-rock")
(defmethod collide ((a <asteroid>) (b <ship>)) "rock-ship")
(defmethod collide ((a <ship>) (b <asteroid>)) "ship-rock")
(defmethod collide ((a <ship>) (b <ship>)) "ship-ship")

(let ((rock (create (class <asteroid>)))
      (vessel (create (class <ship>))))
  (format (standard-output) "~A / ~A~%"
          (collide rock vessel) (collide vessel rock)))
