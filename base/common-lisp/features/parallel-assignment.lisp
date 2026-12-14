;; PSETF evaluates every right-hand value before updating any place.
(defun swap-values (a b)
  (psetf a b
         b a)
  (list a b))

(format t "~A~%" (swap-values 1 2))
