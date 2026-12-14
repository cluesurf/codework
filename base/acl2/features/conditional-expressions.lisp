(in-package "ACL2")

(defun classify-temp (temp)
  (declare (xargs :guard (integerp temp)))
  (let ((tier (if (>= temp 30)
                  "hot"
                  (if (>= temp 15)
                      "mild"
                      "cold"))))
    tier))

(defthm classify-temp-samples
  (and (equal (classify-temp 32) "hot")
       (equal (classify-temp 20) "mild")
       (equal (classify-temp 5) "cold")))
