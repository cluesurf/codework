(defstruct node value next)

(defun make-orphan-weak-ref ()
  (let ((a (make-node :value "orphanA"))
        (b (make-node :value "orphanB")))
    (setf (node-next a) b
          (node-next b) a)
    #+clisp (ext:make-weak-pointer a)
    #+sbcl  (sb-ext:make-weak-pointer a)))

(let* ((head (make-node :value "head"
                        :next (make-node :value "middle"
                                         :next (make-node :value "tail"))))
       (weak-orphan (make-orphan-weak-ref)))
  #+clisp (ext:gc)
  #+sbcl  (sb-ext:gc :full t)
  (format t "tail: ~S~%" (node-value (node-next (node-next head))))
  (format t "orphan alive: ~A~%"
          #+clisp (not (null (ext:weak-pointer-value weak-orphan)))
          #+sbcl  (not (null (sb-ext:weak-pointer-value weak-orphan)))))
