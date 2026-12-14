(in-package "ACL2")

(defun http-label (code)
  (declare (xargs :guard (integerp code)))
  (case code
    (200 "ok")
    (404 "not_found")
    (500 "server_error")
    (otherwise "other")))

(defthm http-label-samples
  (and (equal (http-label 200) "ok")
       (equal (http-label 404) "not_found")
       (equal (http-label 418) "other")))
