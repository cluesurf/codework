(defgeneric greet (obj))

(defun build-greeter-class (class-name)
  (eval `(progn
           (defclass ,class-name ()
             ((name :initarg :name :reader greeter-name)))
           (defmethod greet ((self ,class-name))
             (format nil "hi from ~A" (greeter-name self)))
           (find-class ',class-name))))

(let* ((cls (build-greeter-class 'dynamic-greeter))
       (instance (make-instance cls :name "Ada")))
  (format t "~S~%" (greet instance))
  (format t "class: ~A~%" (class-name cls)))
