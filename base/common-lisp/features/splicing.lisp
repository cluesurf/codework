;; ,@ splices list elements inline instead of embedding a nested sublist.
(let ((middle '(2 3 4))
      (empty '()))
  (format t "spliced: ~A~%" `(1 ,@middle 5))
  (format t "nested:  ~A~%" `(1 ,middle 5))
  (format t "empty:   ~A~%" `(1 ,@empty 5)))
