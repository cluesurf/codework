(defclass <node> ()
  ((label :reader node-label :initarg label)
   (next :accessor node-next :initarg next :initform nil)))

(let* ((tail (create (class <node>) 'label "tail"))
       (middle (create (class <node>) 'label "middle" 'next tail))
       (head (create (class <node>) 'label "head" 'next middle)))
  (let ((orphan-a (create (class <node>) 'label "a"))
        (orphan-b (create (class <node>) 'label "b")))
    (setf (node-next orphan-a) orphan-b)
    (setf (node-next orphan-b) orphan-a))
  ; orphan-a <-> orphan-b is now unreachable and reclaimed by tracing GC
  (format (standard-output) "~A -> ~A -> ~A~%"
          (node-label head)
          (node-label (node-next head))
          (node-label (node-next (node-next head)))))
