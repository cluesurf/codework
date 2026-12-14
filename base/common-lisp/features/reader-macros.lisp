(let ((*readtable* (copy-readtable)))
  (set-macro-character #\] (get-macro-character #\)))
  (set-macro-character #\[
    (lambda (stream char)
      (declare (ignore char))
      (coerce (read-delimited-list #\] stream t) 'vector)))
  (let ((vec (read-from-string "[10 20 30]")))
    (format t "vector:  ~S~%" vec)
    (format t "index 1: ~A~%" (aref vec 1))))
