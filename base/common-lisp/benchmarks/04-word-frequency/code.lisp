(defun count-words-in-bytes (bytes)
  (let ((counts (make-hash-table :test #'equal))
        (total 0)
        (len (length bytes))
        (word (make-array 64 :element-type 'character :adjustable t :fill-pointer 0)))
    (labels ((flush-word ()
               (when (> (fill-pointer word) 0)
                 (let ((key (copy-seq word)))
                   (incf (gethash key counts 0))
                   (incf total)
                   (setf (fill-pointer word) 0)))))
      (dotimes (i len)
        (let ((b (aref bytes i)))
          (cond
            ((<= 65 b 90)
             (vector-push-extend (code-char (+ b 32)) word))
            ((<= 97 b 122)
             (vector-push-extend (code-char b) word))
            (t
             (flush-word)))))
      (flush-word))
    (values counts total)))

(defun top-word-frequencies (counts top-n)
  (let ((entries nil))
    (maphash (lambda (k v) (push (cons k v) entries)) counts)
    (setf entries
          (sort entries
                (lambda (a b)
                  (let ((ca (cdr a))
                        (cb (cdr b)))
                    (if (/= ca cb)
                        (> ca cb)
                        (string< (car a) (car b)))))))
    (loop for pair in entries
          for idx from 0 below top-n
          collect pair)))
