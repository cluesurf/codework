(defmacro define-struct-getters (name &rest fields)
  `(progn
     (defstruct ,name ,@fields)
     ,@(loop for field in fields
             for getter = (intern (format nil "~A-GET-~A" name field))
             for accessor = (intern (format nil "~A-~A" name field))
             collect `(defun ,getter (instance)
                        (,accessor instance)))))

(define-struct-getters point x y)

(let ((p (make-point :x 3 :y 8)))
  (format t "x=~A y=~A~%" (point-get-x p) (point-get-y p)))
