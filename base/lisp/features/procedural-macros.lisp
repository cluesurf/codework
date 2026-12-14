(defmacro make-getters (type-name &rest fields)
  `(progn
     ,@(mapcar (lambda (field)
                 (let ((getter (intern (format nil "~a-GET-~a" type-name field)))
                       (accessor (intern (format nil "~a-~a" type-name field))))
                   `(defun ,getter (obj) (,accessor obj))))
               fields)))

(defstruct point x y)
(make-getters point x y)

(point-get-y (make-point :x 3 :y 8))
