(let ((head (list :head (list :middle (list :tail)))))
  (let ((orphan-a (cons :a nil))
        (orphan-b (cons :b nil)))
    (setf (cdr orphan-a) orphan-b
          (cdr orphan-b) orphan-a))
  ; Unreachable cycle orphan-a <-> orphan-b is reclaimed by tracing GC
  #+sbcl (sb-ext:gc :full t)
  head)
