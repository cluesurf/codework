(defparameter *allowed-roles* '("admin" "editor" "viewer"))

(defun allowed-role-p (role)
  (not (null (member role *allowed-roles* :test #'string=))))

(format t "editor: ~A~%" (allowed-role-p "editor"))
(format t "guest:  ~A~%" (allowed-role-p "guest"))
