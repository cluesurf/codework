;; Uses closer-mop for portable Metaobject Protocol (AMOP) metaclasses.
(asdf:load-system :closer-mop)

(defparameter *registry* nil)

(defclass registry-meta (standard-class) ())

(defmethod closer-mop:validate-superclass
    ((class registry-meta) (superclass standard-class))
  t)

(defmethod initialize-instance :after ((class registry-meta) &key name)
  (push (symbol-name name) *registry*))

(defclass plugin-a () () (:metaclass registry-meta))
(defclass plugin-b () () (:metaclass registry-meta))

(format t "~A~%" (reverse *registry*))
