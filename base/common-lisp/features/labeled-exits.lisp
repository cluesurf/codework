(defun find-cell (grid target)
  (loop named outer
        for row in grid
        for r from 0
        do (loop for val in row
                 for c from 0
                 when (= val target)
                   do (return-from outer (list r c)))
        finally (return-from outer '(-1 -1))))

(format t "~A~%" (find-cell '((1 2 3) (4 5 6)) 5))
(format t "~A~%" (find-cell '((1 2) (3 4)) 9))
