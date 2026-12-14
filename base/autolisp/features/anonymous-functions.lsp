(defun make-adder (step)
  (list 'lambda '(x) (list '+ 'x step))
)

(setq add-five (make-adder 5))
(setq result (apply add-five '(7)))
(princ result) ; 12
