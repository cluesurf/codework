;;; -*- lexical-binding: t; -*-

(defun threaded-sum (left right)
  (let* ((slots (vector 0 0))
         (left-thread (make-thread (lambda () (aset slots 0 (apply #'+ left))) "left"))
         (right-thread (make-thread (lambda () (aset slots 1 (apply #'+ right))) "right")))
    (thread-join left-thread)
    (thread-join right-thread)
    (+ (aref slots 0) (aref slots 1))))

(princ (format "%d\n" (threaded-sum '(1 2 3) '(4 5 6))))
