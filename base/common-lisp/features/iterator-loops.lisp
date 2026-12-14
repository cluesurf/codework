(defun total-chars (words)
  (loop for word in words
        sum (length word)))

(format t "~A~%" (total-chars '("ant" "bear" "cat")))
(format t "~A~%" (total-chars '()))
