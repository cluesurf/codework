;; Uses the standard bordeaux-threads library for portable OS threads.
(asdf:load-system :bordeaux-threads)

(defun threaded-sum (left right)
  (let* ((slots (vector 0 0))
         (t1 (bordeaux-threads:make-thread
              (lambda () (setf (aref slots 0) (reduce #'+ left)))))
         (t2 (bordeaux-threads:make-thread
              (lambda () (setf (aref slots 1) (reduce #'+ right))))))
    (bordeaux-threads:join-thread t1)
    (bordeaux-threads:join-thread t2)
    (+ (aref slots 0) (aref slots 1))))

(format t "~A~%" (threaded-sum '(1 2 3) '(4 5 6)))
