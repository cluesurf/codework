(deftype point-2d () '(cons float (cons float null)))

(defun manhattan (p)
  (check-type p point-2d)
  (+ (abs (first p)) (abs (second p))))

(format t "~,1F~%" (manhattan '(3.0 4.0)))
