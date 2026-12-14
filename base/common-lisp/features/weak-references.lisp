;; Uses the standard trivial-garbage library for portable weak pointers.
(asdf:load-system :trivial-garbage)

(defstruct (node (:constructor make-node (label)))
  label)

(let* ((strong (make-node "cache"))
       (weak-node (trivial-garbage:make-weak-pointer strong)))
  (format t "alive: ~A~%" (trivial-garbage:weak-pointer-value weak-node))
  (setf strong nil)
  (trivial-garbage:gc :full t)
  (format t "after gc: ~A~%" (trivial-garbage:weak-pointer-value weak-node)))
