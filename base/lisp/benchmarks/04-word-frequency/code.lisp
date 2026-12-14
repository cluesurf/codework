(defun count-words (raw-bytes top-n)
  (let ((counts (make-hash-table :test 'equal))
        (total-words 0)
        (buf (make-array 64 :element-type 'character :fill-pointer 0 :adjustable t)))
    (labels ((flush ()
               (when (> (length buf) 0)
                 (let ((word (copy-seq buf)))
                   (incf (gethash word counts 0))
                   (incf total-words)
                   (setf (fill-pointer buf) 0)))))
      (loop for b across raw-bytes do
        (cond
          ((and (>= b 65) (<= b 90))
           (vector-push-extend (code-char (+ b 32)) buf))
          ((and (>= b 97) (<= b 122))
           (vector-push-extend (code-char b) buf))
          (t (flush))))
      (flush))
    (let ((entries '()))
      (maphash (lambda (k v) (push (cons k v) entries)) counts)
      (setf entries
            (sort entries
                  (lambda (a b)
                    (if (/= (cdr a) (cdr b))
                        (> (cdr a) (cdr b))
                        (string< (car a) (car b))))))
      (let* ((limit (min (max 0 top-n) (length entries)))
             (lines '()))
        (loop for entry in entries
              for i from 0 below limit
              do (push (format nil "~A ~D" (car entry) (cdr entry)) lines))
        (push (format nil "total ~D unique ~D" total-words (length entries)) lines)
        (nreverse lines)))))
