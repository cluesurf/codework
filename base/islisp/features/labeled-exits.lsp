(defun find-in-grid (grid target)
  (let ((found nil))
    (block outer
      (for ((r 0 (+ r 1)))
           ((= r (length grid)))
        (let ((row (elt grid r)))
          (for ((c 0 (+ c 1)))
               ((= c (length row)))
            (if (= (elt row c) target)
                (progn
                  (setq found (list r c))
                  (return-from outer found)))))))
    found))

(format (standard-output) "~S~%" (find-in-grid #(#(1 2 3) #(4 5 6)) 5))
