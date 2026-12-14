(defclass base () ())
(defclass left (base) ())
(defclass right (base) ())
(defclass child (left right) ())

(defgeneric trace-order (obj))
(defmethod trace-order ((obj base))  '("Base"))
(defmethod trace-order ((obj left))  (cons "Left"  (call-next-method)))
(defmethod trace-order ((obj right)) (cons "Right" (call-next-method)))
(defmethod trace-order ((obj child)) (cons "Child" (call-next-method)))

(format t "trace: ~A~%" (trace-order (make-instance 'child)))
(format t "methods: ~D~%"
        (length (compute-applicable-methods #'trace-order
                                            (list (make-instance 'child)))))
