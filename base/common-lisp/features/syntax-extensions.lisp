(defmacro repeat (count times-kw do-kw &body body)
  (assert (and (string-equal times-kw "TIMES")
               (string-equal do-kw "DO")))
  `(dotimes (,(gensym "I") ,count)
     ,@body))

(let ((total 0))
  (repeat 3 times do
    (incf total 1))
  (format t "after 3: ~A~%" total))

(let ((total 0))
  (repeat 0 times do
    (incf total 1))
  (format t "after 0: ~A~%" total))
