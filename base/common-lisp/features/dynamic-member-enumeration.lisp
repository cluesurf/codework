(defclass user ()
  ((id     :initarg :id)
   (name   :initarg :name)
   (active :initarg :active)))

(defun sorted-slot-names (instance)
  (let* ((cls (class-of instance))
         (slots #+clisp (clos:class-slots cls)
                #+sbcl  (sb-mop:class-slots cls)
                #+ccl   (ccl:class-slots cls)
                #-(or clisp sbcl ccl) (closer-mop:class-slots cls)))
    (sort (mapcar (lambda (s)
                    (string-downcase
                     (symbol-name
                      #+clisp (clos:slot-definition-name s)
                      #+sbcl  (sb-mop:slot-definition-name s)
                      #+ccl   (ccl:slot-definition-name s)
                      #-(or clisp sbcl ccl) (closer-mop:slot-definition-name s))))
                  slots)
          #'string<)))

(let ((ada (make-instance 'user :id 7 :name "Ada" :active t)))
  (format t "~S~%" (sorted-slot-names ada)))
