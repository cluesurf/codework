(defclass rectangle ()
  ((width  :initarg :width  :reader rect-width)
   (height :initarg :height :reader rect-height)
   (area   :reader rect-area)))

(defmethod initialize-instance :after ((rect rectangle) &key)
  (with-slots (width height area) rect
    (unless (and (> width 0) (> height 0))
      (error "Rectangle dimensions must be positive."))
    (setf area (* width height))))

(let ((rect (make-instance 'rectangle :width 3 :height 6)))
  (format t "~Ax~A area=~A~%" (rect-width rect) (rect-height rect) (rect-area rect)))
(handler-case (make-instance 'rectangle :width -1 :height 4)
  (error (err) (format t "error: ~A~%" err)))
