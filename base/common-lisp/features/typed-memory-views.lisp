(defun sum-view (buf)
  (declare (type (simple-array double-float (*)) buf))
  (let ((total 0.0d0))
    (declare (type double-float total))
    (dotimes (i (length buf) total)
      (incf total (aref buf i)))))

(let ((buf (make-array 4
                       :element-type 'double-float
                       :initial-contents '(1.5d0 2.5d0 3.0d0 4.0d0))))
  (format t "~,1F~%" (sum-view buf)))
