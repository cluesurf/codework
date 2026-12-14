(defclass point ()
  ((x :initarg :x)
   (y :initarg :y)))

(let ((pt (make-instance 'point :x 3 :y 4))
      (pair '("Ada" 42)))
  (with-slots (x y) pt
    (destructuring-bind (name score) pair
      (format t "x=~A y=~A name=~S score=~A~%" x y name score))))
