(defun allowed-role-p (role)
  (not (null (member role '("admin" "editor" "viewer") :test #'string=))))

(list (allowed-role-p "editor") (allowed-role-p "guest"))
